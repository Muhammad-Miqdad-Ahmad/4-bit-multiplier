# 4-Bit Binary Multiplier

A **4×4 unsigned binary multiplier** designed from the gate level up — implemented
three ways: in **Verilog HDL**, as a discrete-IC circuit in **Multisim**, and as a
**PCB layout**. The design takes two 4-bit numbers (`A`, `B`) and produces their
8-bit product (`P = A × B`).

> Digital Logic Design Lab project — built around the classic *array multiplier*
> architecture (a grid of AND gates summed by half adders and full adders).

![Block diagram](images/block-diagram.png)

---

## How it works

An array multiplier computes a product the same way you do long multiplication by
hand, but in binary — and all at once, combinationally.

1. **Partial products.** Each bit of `B` is ANDed with every bit of `A`, producing
   16 partial-product terms (`B[i] & A[j]`). Because a bit is either 0 or 1, each
   AND either passes a shifted copy of `A` through or zeroes it.
2. **Summation.** The partial products are lined up by place value and added with a
   network of **half adders** (2 inputs) and **full adders** (3 inputs, with carry).
   Carries ripple diagonally into the next column.
3. **Product.** The summed columns give the 8 output bits `P[7:0]`.

For 4-bit inputs the largest product is `15 × 15 = 225`, which fits in 8 bits — so no
overflow is possible.

| Stage          | Built from                          |
| -------------- | ----------------------------------- |
| Partial products | 16 × 2-input AND gates            |
| Summation rows | 4 × half adder, 8 × full adder      |
| Adder internals | XOR, AND, OR gates                 |

---

## Repository layout

```
4-bit-multiplier/
├── rtl/                    Verilog source
│   ├── multiplier_4bit.v   top module (array multiplier)
│   ├── full_adder.v        1-bit full adder
│   └── half_adder.v        1-bit half adder
├── sim/                    Self-checking testbench (Icarus Verilog + GTKWave)
│   ├── testbench.v
│   └── README.md
├── hardware/
│   ├── multisim/           NI Multisim schematic (7408 AND + 7483 adder ICs)
│   └── pcb/                PCB board layout (.diy)
├── docs/                   Project proposal & full report (PDF)
└── images/                 Diagrams & simulation screenshots
```

---

## Verilog implementation

The RTL is fully structural — the top module wires together half/full adder
instances exactly like the schematic, so the code maps one-to-one onto the hardware.

```verilog
module multiplier_4bit (
    input  [3:0] A,
    input  [3:0] B,
    output [7:0] P
);
```

### Simulate it

With [Icarus Verilog](https://steveicarus.github.io/iverilog/) installed:

```bash
cd sim
iverilog -o tb.out testbench.v
vvp tb.out
```

The testbench is **self-checking** — it multiplies several vectors and compares each
result against the expected product:

```
PASS: 11 * 9 = 99
PASS: 15 * 15 = 225
PASS: 0 * 7 = 0
...
All tests passed.
```

See [`sim/README.md`](sim/README.md) for waveform viewing with GTKWave.

---

## Hardware design

The same logic was built with real 74-series ICs in **NI Multisim**:

- **7408** quad 2-input AND gates → partial products
- **7483** 4-bit binary full adders → summation rows
- Toggle switches for the `A` / `B` inputs, LEDs for the `P` output

| All inputs LOW | Multiplying (inputs HIGH) |
| :---: | :---: |
| ![Multisim, inputs off](images/multisim-off.png) | ![Multisim, inputs on](images/multisim-on.png) |

The schematic (`hardware/multisim/`) opens in NI Multisim 14.3. A PCB layout for the
circuit is included under `hardware/pcb/`.

### Circuit diagram

![Circuit diagram](images/circuit-diagram.png)

---

## Documentation

- 📄 [Project Proposal](docs/Proposal.pdf)
- 📄 [Full Report](docs/Report.pdf)

---

## Tools used

| Tool | Purpose |
| ---- | ------- |
| Verilog HDL | RTL implementation |
| Icarus Verilog + GTKWave | Simulation & waveform viewing |
| NI Multisim 14.3 | Discrete-IC circuit & simulation |
| (PCB tool, `.diy`) | Board layout |

---

## License

Released under the [MIT License](LICENSE).
