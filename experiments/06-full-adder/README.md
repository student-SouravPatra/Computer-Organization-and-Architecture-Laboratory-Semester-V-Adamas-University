# Experiment 06 – Full Adder

## Aim

Implement and verify a full adder that adds two data bits and an incoming carry.

## Theory

A full adder computes the sum of `A`, `B`, and `Cin`, producing `Sum` and `Cout`. Cascading full adders enables multi-bit addition.

## Working Principle

`Sum` is high when an odd number of inputs is high. `Cout` is high when at least two inputs are high.

## Boolean Expressions

$$Sum = A \oplus B \oplus C_{in}$$

$$C_{out} = (A \cdot B) + (A \cdot C_{in}) + (B \cdot C_{in})$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First addend bit |
| `B` | Input | 1 bit | Second addend bit |
| `Cin` | Input | 1 bit | Carry into the stage |
| `Sum` | Output | 1 bit | Low result bit |
| `Cout` | Output | 1 bit | Carry out of the stage |

## Logic Diagram

![Full Adder Block Diagram](../../assets/diagrams/06-full-adder-block.png)

## Truth Table

![Full Adder Truth Table](../../assets/truth-tables/06-full-adder.png)

## Circuit Diagram

![Full Adder Logic Circuit](../../assets/diagrams/06-full-adder-circuit.png)

## VHDL Implementation

[View complete design source](full_adder.vhd)

```vhdl
Sum  <= A xor B xor Cin;
Cout <= (A and B) or (A and Cin) or (B and Cin);
```

## Testbench

[View complete self-checking testbench](tb_full_adder.vhd)

## Simulation Waveform

![Full Adder Simulation Waveform](../../assets/waveforms/06-full-adder.png)

For `111`, both `Sum` and `Cout` are high.

## Output Analysis

The testbench compares the sum and carry against every combination of `A`, `B`, and `Cin`.

## Result and Conclusion

The full adder was implemented with direct Boolean equations and covers all eight input combinations.

[← Previous: Half Adder](../05-half-adder/README.md) &nbsp;&nbsp; [Next: 8-to-1 Multiplexer →](../07-8-to-1-multiplexer/README.md)
