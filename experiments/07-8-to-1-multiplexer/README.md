# Experiment 07 – 8-to-1 Multiplexer

## Aim

Implement and verify an 8-to-1 multiplexer using VHDL.

## Theory

A multiplexer routes one of several data inputs to a single output according to a binary select code.

## Working Principle

Three select lines, `S(2 downto 0)`, encode eight states from `000` through `111`. Each state chooses the corresponding input `D(0)` through `D(7)`.

## Boolean Expression

$$Y = \overline{S_2}\,\overline{S_1}\,\overline{S_0}D_0
+ \overline{S_2}\,\overline{S_1}S_0D_1
+ \cdots
+ S_2S_1S_0D_7$$

## Input/Output Description

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `D(7 downto 0)` | Input | 8 bits | Multiplexer data inputs |
| `S(2 downto 0)` | Input | 3 bits | Binary select code |
| `Y` | Output | 1 bit | Selected data value |

## Logic Diagram

![8-to-1 Multiplexer Block Diagram](../../assets/diagrams/07-8-to-1-multiplexer-block.png)

## Truth Table

![8-to-1 Multiplexer Truth Table](../../assets/truth-tables/07-8-to-1-multiplexer.png)

## Circuit Diagram

The block diagram and truth table show the relationship from each select code to the selected data input.

## VHDL Implementation

[View complete design source](mux8.vhd)

```vhdl
with S select
    Y <= D(0) when "000",
         D(1) when "001",
         D(2) when "010",
         D(3) when "011",
         D(4) when "100",
         D(5) when "101",
         D(6) when "110",
         D(7) when "111",
         'X'  when others;
```

## Testbench

[View complete self-checking testbench](tb_mux8.vhd)

## Simulation Waveform

![8-to-1 Multiplexer Simulation Waveform](../../assets/waveforms/07-8-to-1-multiplexer.png)

The source waveform demonstrates that the select code determines which data bit appears at `Y`.

## Output Analysis

For select code `101`, `Y` follows `D(5)`; in general, select code $S$ routes `D(S)` to `Y`.

## Result and Conclusion

The 8-to-1 multiplexer was implemented with a selected signal assignment and verified across all eight select codes.

[← Previous: Full Adder](../06-full-adder/README.md) &nbsp;&nbsp; [Next: Laboratory Index →](../../README.md)
