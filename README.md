# 32-bit Single-Cycle RISC-V (RV32I Subset) in SystemVerilog

A structural single-cycle RISC-V processor with a Harvard memory layout: separate instruction and data memories, CPI = 1.

**Supported instructions:** `add`, `sub`, `and`, `or`, `slt`, `addi`, `lw`, `sw`, `beq`, `jal`

## Module hierarchy

```
MahmutErenKepez_Top               (top.sv)
├── MahmutErenKepez_RISCV          (riscv_core.sv)
│   ├── MahmutErenKepez_Controller (Controller.sv: main decoder + ALU decoder)
│   └── MahmutErenKepez_Datapath   (Datapath.sv)
│       ├── FlopR (PC), Adder x2 (PC+4, branch target), Mux2/Mux3
│       ├── RegFile  (32 x 32, x0 hard-wired to 0)
│       ├── SignExt  (I / S / B / J immediates)
│       └── ALU      (AND, OR, ADD, SUB, SLT + zero flag)
├── MahmutErenKepez_InstMem        (instmem.sv: test program)
└── MahmutErenKepez_DataMem        (datamem.sv)
```

## Test program (`instmem.sv`)

```asm
addi x2, x0, 5
addi x3, x0, 12
add  x4, x2, x3      # x4 = 17
or   x5, x2, x3
and  x6, x2, x3
sw   x4, 84(x0)      # mem[84] = 17
beq  x2, x2, -4
```

The self-checking testbench prints PC, `x2`, `x3` and `x4` every cycle and passes when `17` is stored at address `84`.

## Simulate (Vivado xsim)

```bash
xvlog -sv src/*.sv sim/tb.sv
xelab MahmutErenKepez_Testbench -s sim
xsim sim -R          # -> "TEST BASARILI (PASSED) - Sonuc: 17"
```

## Credits
The microarchitecture follows Harris & Harris, *Digital Design and Computer Architecture: RISC-V Edition*.

*Course project: EED4521 Advanced Logic Design, Assignment 5 (Dokuz Eylül University).*
