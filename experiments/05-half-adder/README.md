# Experiment 05 – Half Adder

## Aim

Implement and verify a half adder that adds two binary digits.

## Theory

A half adder adds two one-bit inputs. It produces a sum bit and a carry bit, but does not accept an incoming carry.

## Working Principle

The sum is the XOR of `A` and `B`. The carry is the AND of `A` and `B`.

## Boolean Expressions

$$Sum = A \oplus B$$

$$Carry = A \cdot B$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `A` | Input | 1 bit | First binary digit |
| `B` | Input | 1 bit | Second binary digit |
| `Sum` | Output | 1 bit | Low result bit |
| `Carry` | Output | 1 bit | Carry to the next stage |

## Logic Diagram

![Half Adder Block Diagram](../../assets/diagrams/05-half-adder-block.png)

## Truth Table

![Half Adder Truth Table](../../assets/truth-tables/05-half-adder.png)

## Circuit Diagram

![Half Adder Logic Circuit](../../assets/diagrams/05-half-adder-circuit.png)

## VHDL Implementation

[View complete design source](half_adder.vhd)

```vhdl
Sum   <= A xor B;
Carry <= A and B;
```

## Testbench

[View complete self-checking testbench](tb_half_adder.vhd)

## Simulation Waveform

![Half Adder Simulation Waveform](../../assets/waveforms/05-half-adder.png)

For `11`, the sum is `0` and the carry is `1`.

## Output Analysis

The sum represents parity between `A` and `B`, while carry is high only when both inputs are high.

## Result and Conclusion

The half adder was implemented using XOR and AND equations and checked for all four input combinations.

[← Previous: NOR Gate](../04-nor-gate/README.md) &nbsp;&nbsp; [Next: Full Adder →](../06-full-adder/README.md)
