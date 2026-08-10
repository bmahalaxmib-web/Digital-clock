`timescale 1ns/1ps

module digital_clock_tb;

    reg clk;
    reg reset;

    wire [5:0] seconds;
    wire [5:0] minutes;
    wire [4:0] hours;

    // 10 Hz simulation clock
    digital_clock #(
        .CLK_FREQ(10)
    ) uut (
        .clk(clk),
        .reset(reset),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );

    // 10 Hz clock: 50 ns HIGH, 50 ns LOW
    initial begin
        clk = 0;
        forever #50 clk = ~clk;
    end

    initial begin
        reset = 1;

        #200;
        reset = 0;

        // Run simulation
        #7000;

        $finish;
    end

    always @(posedge clk) begin
        if (!reset) begin
            $display(
                "Time = %02d:%02d:%02d",
                hours,
                minutes,
                seconds
            );
        end
    end

endmodule