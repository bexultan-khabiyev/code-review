# Code Review

This repository contains a code review and corrected versions of the Verilog modules provided as part of the technical challenge for the Zero Point Motion Launchpad program.

## Contents

### rtl/

* `clock_spacer.v` – generates a single-cycle enable pulse at a reduced rate.
* `reset_delay.v` – generates a delayed reset release using a clock-enable pulse.
* `fifo.v` – corrected synchronous FIFO implementation.

### tb/

* `tb_clock_spacer.v` – verifies the pulse generation behaviour.
* `tb_reset_delay.v` – verifies delayed reset release.
* `tb_fifo_depth.v` – verifies FIFO write, read, full and empty behaviour.

### docs/

* `report.pdf` – review report and supporting simulation results

## Toolchain

* Vivado 2023.2
* XSim behavioural simulation

Target device:

* XC7A35TICSG324-1L (Artix-7)