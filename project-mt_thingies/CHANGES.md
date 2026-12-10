# Changes (fixed version)

Kept the structure from figure 9: UART FSM -> bus (Select, Address, R/W, Data) -> UART with SCCR, SCSR and the address decoder. The original files are in `reference-unused/original/`.

## New
- `project_uart_control.vhdl`: the UART controller (section 6.2.1), one-hot FSM with the 6 states of our design: s0 idle, s1 polling, s2 init (save the light state, clear the counter), s3 wait TDRE, s4 load TDR, s5 read RDR. It sends the 6 bytes "Mg Sr" + CR (space 20, CR 0D) every time the light changes. Each character received from the PC toggles "invert": the letters of the next messages are sent in the opposite case (Mg Sr <-> mG sR).

## Fixed
- Compile errors: the 8-bit bus connected to the 2-bit address, the 2-bit vs 3-bit address, `i_3 => open` on a mux input.
- Everything runs on the 100 MHz clock (section 7.2). The baud rates are enable pulses, not clocks. Before, the UART ran on 25 MHz (all baud rates 4x too slow), and RX, TX and the registers were clocked by BClk/BClkx8.
- Lab 3 runs on 1 Hz from `clk_div` again (it was at 25 MHz, so the lights would change every few microseconds), with the debouncer and the seven-segment display (`AN`, `SEG`).
- Baud rate generator: the version that was tested (8/8 rates), with reset.
- RX and TX: replaced with versions that run on the 100 MHz clock with enable pulses, and that were tested at the real baud rate. The original TX sends a correct frame, but it is clocked by BClk. The original RX had no synchronizer, and `o_rdrfSet` was never driven.
- Address decoder rewritten from table 3. Before, `int_sel` was never assigned, and `o_sccrLoad` and the data bus had several drivers.
- SCSR (TDRE, RDRF, OE, FE) and SCCR (TIE, RIE, SEL) are separate, and IRQ follows section 5.5. Before, the flags were written into SCCR and SCSR was never loaded.
- The data bus is split in two (`i_data` / `o_data`), since there is no tri-state inside the FPGA.

## Removed from the top level
- The lab 4 keyboard (not in table 4, its output was not used, and lab 4 did not work on the board). The files are in `reference-unused/`.

## Tests
`make -f Makefile.check check` runs tb_baudRate, tb_project_uart (bus, TX, RX, FE, OE, IRQ), tb_project_uart_control (messages + invert) and tb_project_topLevel (first message after reset).

## Vivado
Design sources: all `.vhdl` files in this folder and in `components/` (they compile in VHDL-93 and VHDL-2008). Do not add `testbench/` (VHDL-2008, simulation only). Constraints: `pin_map.xdc`.

## Simulation
`powershell -ExecutionPolicy Bypass -File .\sim.ps1 tb_project_uart` (or `-All`), or `make -f Makefile.check check`.
