# Experiment 02 – OR Gate

## Aim

Implement and verify a two-input OR gate using VHDL.

## Theory

The OR gate is a combinational circuit whose output is high when at least one input is high.

## Working Principle

The entity receives `A` and `B` and evaluates `Y <= A or B`. Boolean addition is used: multiple high inputs do not produce a carry in a standard OR gate.

## Boolean Expression

$$Y = A \lor B = A + B$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First binary input |
| `B` | Input | 1 bit | Second binary input |
| `Y` | Output | 1 bit | OR result |

## Logic Diagram

![OR Gate Symbol](../../assets/diagrams/02-or-gate-symbol.png)

## Truth Table

![OR Gate Truth Table](../../assets/truth-tables/02-or-gate.png)

## Circuit Diagram

The gate symbol above represents the standard two-input OR circuit.

## VHDL Implementation

[View complete design source](or_gate.vhd)

```vhdl
Y <= A or B;
```

## Testbench

[View complete self-checking testbench](tb_or_gate.vhd)

The testbench applies all four input combinations and asserts the expected value of `Y`.

## Simulation Waveform

![OR Gate Simulation Waveform](../../assets/waveforms/02-or-gate.png)

The source waveform demonstrates the high output whenever `A` or `B` is high.

## Output Analysis

Only `00` produces a low output. The `01`, `10`, and `11` combinations produce a high output.

## Result and Conclusion

The OR gate was described as a concise dataflow implementation and checked against its truth table. GHDL execution status is not claimed because GHDL is not installed in the implementation environment.

[← Previous: AND Gate](../01-and-gate/README.md) &nbsp;&nbsp; [Next: NAND Gate →](../03-nand-gate/README.md)
