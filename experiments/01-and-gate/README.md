# Experiment 01 – AND Gate

## Aim

Implement and verify a two-input AND gate using VHDL.

## Theory

The AND gate is a basic combinational logic circuit. Its output is high only when every input is high.

## Working Principle

The entity accepts inputs `A` and `B`, each represented by `std_logic`, and produces `Y`. The dataflow assignment evaluates $Y = A \cdot B$.

## Boolean Expression

$$Y = A \land B = A \cdot B$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First binary input |
| `B` | Input | 1 bit | Second binary input |
| `Y` | Output | 1 bit | AND result |

## Logic Diagram

![AND Gate Symbol](../../assets/diagrams/01-and-gate-symbol.png)

## Truth Table

![AND Gate Truth Table](../../assets/truth-tables/01-and-gate.png)

## Circuit Diagram

The gate symbol above represents the standard two-input AND circuit.

## VHDL Implementation

[View complete design source](and_gate.vhd)

```vhdl
Y <= A and B;
```

## Testbench

[View complete self-checking testbench](tb_and_gate.vhd)

The testbench applies `00`, `01`, `10`, and `11` and asserts the corresponding expected output.

## Simulation Waveform

![AND Gate Simulation Waveform](../../assets/waveforms/01-and-gate.png)

The source waveform shows `Y` rising only when both inputs are high.

## Output Analysis

The output remains low for `00`, `01`, and `10`. It becomes high only for `11`, matching Boolean multiplication.

## Result and Conclusion

The AND gate was described in VHDL and verified against the four-row truth table. GHDL execution status is not claimed because GHDL is not installed in the implementation environment.

[← Previous: Laboratory Index](../../README.md) &nbsp;&nbsp; [Next: OR Gate →](../02-or-gate/README.md)
