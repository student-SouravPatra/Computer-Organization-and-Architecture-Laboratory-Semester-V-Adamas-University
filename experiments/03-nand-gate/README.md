# Experiment 03 – NAND Gate

## Aim

Implement and verify a two-input NAND gate using VHDL.

## Theory

NAND combines AND operation with inversion. It is a universal logic gate because other gate functions can be constructed from it.

## Working Principle

The internal AND result is inverted to form `Y`. In VHDL this is represented directly with the `nand` operator.

## Boolean Expression

$$Y = \overline{A \cdot B}$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First binary input |
| `B` | Input | 1 bit | Second binary input |
| `Y` | Output | 1 bit | NAND result |

## Logic Diagram

![NAND Gate Symbol](../../assets/diagrams/03-nand-gate-symbol.png)

## Truth Table

![NAND Gate Truth Table](../../assets/truth-tables/03-nand-gate.png)

## Circuit Diagram

![NAND Equivalent Circuit](../../assets/diagrams/03-nand-gate-circuit.png)

## VHDL Implementation

[View complete design source](nand_gate.vhd)

```vhdl
Y <= A nand B;
```

## Testbench

[View complete self-checking testbench](tb_nand_gate.vhd)

## Simulation Waveform

![NAND Gate Simulation Waveform](../../assets/waveforms/03-nand-gate.png)

The output falls when both inputs become high.

## Output Analysis

The output is high for `00`, `01`, and `10`; it is low only for `11`.

## Result and Conclusion

The NAND gate was implemented by complementing the two-input AND function and checked against all four input combinations.

[← Previous: OR Gate](../02-or-gate/README.md) &nbsp;&nbsp; [Next: NOR Gate →](../04-nor-gate/README.md)
