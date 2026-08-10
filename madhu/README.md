# Verilog Digital Clock

A simple **24-hour digital clock designed in Verilog HDL**. The clock keeps track of hours, minutes, and seconds and is suitable for FPGA implementation and simulation.

## Features

* 24-hour time format (`00:00:00` to `23:59:59`)
* Seconds, minutes, and hours counters
* Synchronous clock-based timekeeping
* Active-high reset
* Parameterized input clock frequency
* Synthesizable Verilog RTL
* Includes a simulation testbench

## Project Structure

```text
verilog-digital-clock/
│── digital_clock.v
├──digital_clock_tb.v
└── README.md
|___ Expected simulation output

```

## How It Works

The design uses an FPGA system clock as its input. A counter divides the system clock down to a **1-second interval**.

The time counters operate as follows:

```text
Seconds: 00 → 59
Minutes: 00 → 59
Hours:   00 → 23
```

When seconds reach `59`, they reset to `00` and increment the minutes.

When minutes reach `59`, they reset to `00` and increment the hours.

When hours reach `23`, the next hour becomes `00`.

The clock therefore continuously cycles through:

```text
00:00:00
   ↓
00:00:01
   ↓
   ...
23:59:59
   ↓
00:00:00
```

## Module Interface

### `digital_clock`

| Signal    | Direction | Width | Description       |
| --------- | --------- | ----: | ----------------- |
| `clk`     | Input     |     1 | FPGA system clock |
| `reset`   | Input     |     1 | Active-high reset |
| `seconds` | Output    |     6 | Seconds counter   |
| `minutes` | Output    |     6 | Minutes counter   |
| `hours`   | Output    |     5 | Hours counter     |

## Clock Frequency

The module uses a parameter called `CLK_FREQ`.

For a typical FPGA board with a **50 MHz clock**:

```verilog
digital_clock #(
    .CLK_FREQ(50_000_000)
) uut (
    .clk(clk),
    .reset(reset),
    .seconds(seconds),
    .minutes(minutes),
    .hours(hours)
);
```

For simulation, a much smaller clock frequency can be used:

```verilog
digital_clock #(
    .CLK_FREQ(10)
) uut (
    .clk(clk),
    .reset(reset),
    .seconds(seconds),
    .minutes(minutes),
    .hours(hours)
);
```

This allows the clock behavior to be observed quickly during simulation.

## Simulation

The project includes a testbench:

```text
tb/digital_clock_tb.v
```

The testbench:

1. Generates a clock signal.
2. Applies reset.
3. Starts the digital clock.
4. Displays the current time in the simulator console.
5. Stops the simulation after a specified period.

### Example Output

```text
Time = 00:00:00
Time = 00:00:01
Time = 00:00:02
Time = 00:00:03
...
Time = 00:00:59
Time = 00:01:00
Time = 00:01:01
```

## Running with Icarus Verilog

Install **Icarus Verilog** and run:

```bash
iverilog -o digital_clock_sim \
    rtl/digital_clock.v \
    tb/digital_clock_tb.v
```

Then execute the simulation:

```bash
vvp digital_clock_sim
```

The current clock value will be printed in the terminal.

## Viewing Waveforms

To generate a VCD waveform file, add the following to the testbench:

```verilog
initial begin
    $dumpfile("digital_clock.vcd");
    $dumpvars(0, digital_clock_tb);
end
```

Then run:

```bash
iverilog -o digital_clock_sim \
    rtl/digital_clock.v \
    tb/digital_clock_tb.v

vvp digital_clock_sim
```

The generated `digital_clock.vcd` file can be opened using **GTKWave**.

## FPGA Implementation

For FPGA hardware, connect the `clk` input to the board's system clock.

For example, for a 50 MHz FPGA clock:

```verilog
parameter integer CLK_FREQ = 50_000_000;
```

The `seconds`, `minutes`, and `hours` outputs can then be connected to:

* LEDs
* 7-segment displays
* LCD displays
* Other FPGA display interfaces

## Future Improvements

Possible improvements include:

* [ ] Add a 7-segment display driver
* [ ] Display `HH:MM:SS` on six 7-segment displays
* [ ] Add clock-set buttons
* [ ] Add alarm functionality
* [ ] Add 12/24-hour mode
* [ ] Add FPGA constraints files
* [ ] Add waveform screenshots
* [ ] Add support for different FPGA boards

## Technologies Used
Verilog HDL
FPGA
Icarus Verilog
GTKWave
