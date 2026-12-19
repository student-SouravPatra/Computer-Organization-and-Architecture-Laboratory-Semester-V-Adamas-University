<div align="center">

# Computer Organization and Architecture Laboratory – Semester V | ADAMAS UNIVERSITY

[![VHDL](https://img.shields.io/badge/Language-VHDL-5C2D91)](.)
[![Semester](https://img.shields.io/badge/Semester-V-blue)](.)
[![Programme](https://img.shields.io/badge/Programme-B.Tech_CSE_(AIML)-green)](.)
[![University](https://img.shields.io/badge/University-Adamas_University-orange)](.)
[![License](https://img.shields.io/badge/Visibility-Public-success)](.)

</div>

## Project Overview

This repository documents the **Computer Organization and Architecture Laboratory** for Semester V. It contains seven VHDL digital circuit experiments, original laboratory assets, complete RTL source files, self-checking testbenches, truth tables, circuit diagrams and simulation waveforms.

The implementation emphasizes clear entity declarations, synthesizable dataflow logic and independent testbenches that verify every required input combination.

## Academic Information

| Field | Details |
|---|---|
| Author | Sourav Patra |
| University | Adamas University |
| Programme | B.Tech CSE (AIML) |
| Semester | V |
| Subject | Computer Organization and Architecture Laboratory |
| Implementation Language | VHDL |

## Learning Objectives

- Understand combinational logic implementation in VHDL.
- Apply Boolean expressions to synthesizable RTL descriptions.
- Simulate and verify standard digital building blocks.
- Interpret truth tables and timing diagrams.
- Use assertions and self-checking testbenches.
- Organize an academic hardware description project professionally.

## Laboratory Experiment Index

| No. | Experiment | Diagram | Truth Table | VHDL | Testbench | Waveform |
|---:|---|---|---|---|---|---|
| 01 | [AND Gate](experiments/01-and-gate/README.md) | [View](assets/diagrams/01-and-gate-symbol.png) | [View](assets/truth-tables/01-and-gate.png) | [Source](experiments/01-and-gate/and_gate.vhd) | [Testbench](experiments/01-and-gate/tb_and_gate.vhd) | [View](assets/waveforms/01-and-gate.png) |
| 02 | [OR Gate](experiments/02-or-gate/README.md) | [View](assets/diagrams/02-or-gate-symbol.png) | [View](assets/truth-tables/02-or-gate.png) | [Source](experiments/02-or-gate/or_gate.vhd) | [Testbench](experiments/02-or-gate/tb_or_gate.vhd) | [View](assets/waveforms/02-or-gate.png) |
| 03 | [NAND Gate](experiments/03-nand-gate/README.md) | [View](assets/diagrams/03-nand-gate-symbol.png) | [View](assets/truth-tables/03-nand-gate.png) | [Source](experiments/03-nand-gate/nand_gate.vhd) | [Testbench](experiments/03-nand-gate/tb_nand_gate.vhd) | [View](assets/waveforms/03-nand-gate.png) |
| 04 | [NOR Gate](experiments/04-nor-gate/README.md) | [View](assets/diagrams/04-nor-gate-symbol.png) | [View](assets/truth-tables/04-nor-gate.png) | [Source](experiments/04-nor-gate/nor_gate.vhd) | [Testbench](experiments/04-nor-gate/tb_nor_gate.vhd) | [View](assets/waveforms/04-nor-gate.png) |
| 05 | [Half Adder](experiments/05-half-adder/README.md) | [View](assets/diagrams/05-half-adder-block.png) | [View](assets/truth-tables/05-half-adder.png) | [Source](experiments/05-half-adder/half_adder.vhd) | [Testbench](experiments/05-half-adder/tb_half_adder.vhd) | [View](assets/waveforms/05-half-adder.png) |
| 06 | [Full Adder](experiments/06-full-adder/README.md) | [View](assets/diagrams/06-full-adder-block.png) | [View](assets/truth-tables/06-full-adder.png) | [Source](experiments/06-full-adder/full_adder.vhd) | [Testbench](experiments/06-full-adder/tb_full_adder.vhd) | [View](assets/waveforms/06-full-adder.png) |
| 07 | [8-to-1 Multiplexer](experiments/07-8-to-1-multiplexer/README.md) | [View](assets/diagrams/07-8-to-1-multiplexer-block.png) | [View](assets/truth-tables/07-8-to-1-multiplexer.png) | [Source](experiments/07-8-to-1-multiplexer/mux8.vhd) | [Testbench](experiments/07-8-to-1-multiplexer/tb_mux8.vhd) | [View](assets/waveforms/07-8-to-1-multiplexer.png) |

## Digital Circuit Gallery

<div align="center">

| AND | OR | NAND |
|---|---|---|
| ![AND Gate](assets/diagrams/01-and-gate-symbol.png) | ![OR Gate](assets/diagrams/02-or-gate-symbol.png) | ![NAND Gate](assets/diagrams/03-nand-gate-symbol.png) |

| NOR | Half Adder | Full Adder |
|---|---|---|
| ![NOR Gate](assets/diagrams/04-nor-gate-symbol.png) | ![Half Adder](assets/diagrams/05-half-adder-block.png) | ![Full Adder](assets/diagrams/06-full-adder-block.png) |

| 8-to-1 Multiplexer | |
|---|---|
| ![8-to-1 Multiplexer](assets/diagrams/07-8-to-1-multiplexer-block.png) | |

</div>

## Repository Structure

```text
.
├── README.md
├── .gitignore
├── .gitattributes
├── COA-Images.zip
├── docs/
│   └── COA-Lab-Typed.pdf
├── assets/
│   ├── diagrams/
│   ├── truth-tables/
│   └── waveforms/
└── experiments/
    ├── 01-and-gate/
    ├── 02-or-gate/
    ├── 03-nand-gate/
    ├── 04-nor-gate/
    ├── 05-half-adder/
    ├── 06-full-adder/
    └── 07-8-to-1-multiplexer/
```

## Technologies and Tools

- VHDL-2008-compatible IEEE `std_logic_1164`
- GHDL for analysis and simulation, when installed
- GTKWave for waveform viewing, when installed
- Git and GitHub for version control and publishing
- GitHub Markdown and Shields.io

## VHDL Implementation Details

Each experiment uses a named entity and synthesizable architecture. Gate circuits use dataflow assignments, adders use direct Boolean equations, and the multiplexer uses a selected signal assignment. The testbenches instantiate the design under test and use `assert` statements to detect mismatches.

## Compilation and Simulation

Run all commands from the repository root.

```powershell
cd D:\coa

# Enter an experiment folder
cd experiments\01-and-gate

# Compile if GHDL is installed
ghdl -a and_gate.vhd
ghdl -a tb_and_gate.vhd
ghdl -e tb_and_gate
ghdl -r tb_and_gate --assert-level=error
```

The testbench entity and source filenames follow a consistent pattern for each experiment.

## Testing and Verification

- Every two-input gate testbench covers all four input combinations.
- The half-adder testbench covers all four input combinations.
- The full-adder testbench covers all eight input combinations.
- The multiplexer testbench checks all eight select values and alternate data patterns.
- A test result is reported only after GHDL executes the assertion checks.

GHDL was not detected in the implementation environment; therefore no successful simulation result is claimed by this repository.

## Laboratory Record

The original computer-typed laboratory record is preserved unchanged.

- [View Laboratory Record](docs/COA-Lab-Typed.pdf)
- [Download Laboratory Record](https://raw.githubusercontent.com/student-SouravPatra/Computer-Organization-and-Architecture-Laboratory-Semester-V-Adamas-University/main/docs/COA-Lab-Typed.pdf)
- [Markdown Laboratory Preview](experiments/01-and-gate/README.md)

## Learning Outcomes

After completing these experiments, students can translate truth tables into Boolean expressions, describe combinational circuits in VHDL, build reusable testbenches and correlate simulation outputs with digital circuit diagrams.

## Author

**Sourav Patra**  
B.Tech CSE (AIML), Adamas University
