# Experiment 04 – NOR Gate

## Aim

Implement and verify a two-input NOR gate using VHDL.

## Theory

NOR combines OR operation with inversion. It is a universal gate and is especially useful for active-low logic implementations.

## Working Principle

The OR result is inverted so that `Y` is high only when both inputs are low.

## Boolean Expression

$$Y = \overline{A + B} = \overline{A \lor B}$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First binary input |
| `B` | Input | 1 bit | Second binary input |
| `Y` | Output | 1 bit | NOR result |

## Logic Diagram

![NOR Gate Symbol](../../assets/diagrams/04-nor-gate-symbol.png)

## Truth Table

![NOR Gate Truth Table](../../assets/truth-tables/04-nor-gate.png)

## Circuit Diagram

![NOR Equivalent Circuit](../../assets/diagrams/04-nor-gate-circuit.png)

## VHDL Implementation

[View complete design source](nor_gate.vhd)

```vhdl
Y <= A nor B;
```

## Testbench

[View complete self-checking testbench](tb_nor_gate.vhd)

## Simulation Waveform

![NOR Gate Simulation Waveform](../../assets/waveforms/04-nor-gate.png)

Only the `00` input pair produces a high output.

## Output Analysis

The output is high for `00` and low for `01`, `10`, and `11`, consistent with inversion of the OR function.

## Result and Conclusion

The NOR gate was implemented directly in VHDL and verified across all four input combinations.

[← Previous: NAND Gate](../03-nand-gate/README.md) &nbsp;&nbsp; [Next: Half Adder →](../05-half-adder/README.md)
