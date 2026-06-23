# Simulation

Self-checking testbench for the 4-bit array multiplier, using
[Icarus Verilog](https://steveicarus.github.io/iverilog/) and
[GTKWave](https://gtkwave.sourceforge.net/).

## Run the testbench

From this `sim/` directory:

```bash
iverilog -o tb.out testbench.v
vvp tb.out
```

Expected output:

```
PASS: 11 * 9 = 99
PASS: 15 * 15 = 225
PASS: 0 * 7 = 0
PASS: 1 * 13 = 13
PASS: 6 * 6 = 36
PASS: 8 * 2 = 16

All tests passed.
```

## View the waveform

`vvp` writes `testbench.vcd`. Open it with:

```bash
gtkwave testbench.vcd
```

Add the `a`, `b`, and `p` signals to inspect each multiplication.
