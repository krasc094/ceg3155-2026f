// CEG3155 Project report: UART Design

// ---------- helpers ----------

#let todo(body) = box(fill: yellow.lighten(50%), inset: (x: 3pt, y: 1pt), outset: (y: 2pt))[*TODO:* #body]

// known problem in the code, to fix (or to explain in the report)
#let fixme(body) = block(fill: red.lighten(80%), inset: 6pt, radius: 3pt, width: 100%)[*FIX:* #body]

#let fig(path, caption, width: 100%) = figure(image(path, width: width), caption: caption)

// placeholder until the screenshot exists: replace #shot(...) by #fig("docs/images/<name>.png", [...])
#let shot(name, tb, signals, caption) = figure(kind: image,
  rect(width: 100%, inset: 10pt, fill: luma(235), stroke: 0.5pt + luma(160))[
    #align(left)[*Screenshot to add:* #raw("docs/images/" + name + ".png") \
    *Testbench:* #raw(tb) \
    *Signals:* #signals]
  ],
  caption: caption,
)

// small K-map table: corner label, column labels, then one array per row
#let kmap(corner, cols, rows) = table(
  columns: cols.len() + 1,
  align: center,
  inset: 4pt,
  corner, ..cols.map(c => [*#c*]),
  ..rows.flatten(),
)

// ---------- document style ----------

#set document(title: "CEG3155 Project - UART Design")
#set page(paper: "us-letter", margin: 1in)
#set text(font: ("Times New Roman", "TeX Gyre Termes", "Libertinus Serif"), size: 11pt)
#set par(justify: true)
#show raw: set text(font: ("DejaVu Sans Mono",))
#show raw.where(block: true): block.with(fill: luma(243), radius: 4pt, inset: 8pt, width: 100%)

#show heading.where(level: 1): it => block(above: 1.8em, below: 1.1em)[
  #text(size: 16pt, weight: "bold", it.body)
  #v(-0.5em)
  #line(length: 2.2em, stroke: 1.5pt)
]
#show heading.where(level: 2): set text(size: 12pt)
#show heading.where(level: 3): it => block(above: 1.2em, below: 0.8em,
  text(size: 11pt, weight: "bold", style: "italic", it.body))

// ---------- title page (no page number) ----------

#page(numbering: none)[
  #align(center)[
    #v(2em)
    #image("docs/images/uottawa.png", width: 32%)
    #v(3em)
    #text(size: 20pt, weight: "bold")[Project - UART Design] \
    #v(0.2em)
    #text(size: 16pt, weight: "bold")[Debuggable Traffic Light Controller]
    #v(0.8em)
    #text(size: 13pt, weight: "bold", style: "italic", underline[CEG3155-Digital Systems II]) \
    #text(weight: "bold")[Fall 2026] \
    #text(weight: "bold")[School of Electrical Engineering and Computer Science] \
    #text(weight: "bold")[University of Ottawa]
    #v(1.2em)
    #text(size: 13pt)[Course Coordinator:] \
    #text(size: 10pt)[Prof. Rami Abielmona]
    #v(0.8em)
    #text(size: 13pt)[Teaching Assistants:] \
    #text(size: 10pt, style: "italic")[Mathis Hurens Barrette]
  ]
  #v(1fr)
  #align(center)[
    *Group: 11* \
    *Student Name and number:* Marcel Traore 300379484 \
    *Student Name and number:* Kai Rasco \#300304789 \
    *Experiment Date: December 9th 2026* \
    *Submission Date: December 9th 2026*
  ]
  #v(3em)
]

#set page(numbering: "-1-", number-align: center)
#counter(page).update(1)

#outline(title: [Table of content], depth: 2)

#pagebreak()

// ---------- report ----------

= Introduction

The goal of the project is to implement the UART theory learned in class. That includes the transmitter, the receiver and the baud rate generator in VHDL. We also incorporate the traffic light controller from our previous lab to produce a real-time debuggable system. To make sure our design works, we run simulations and flash our Nexys board.

This project is important because UART is one of the most common ways for a microcontroller to talk to a PC. With a debug port, we can see what the system is doing without probing it, which makes it much easier to test.



= Discussion of Problem

In the problem presented, we have four main states:

1) main street green/side street red
2) main street yellow/side street red
3) main street red/side street green
4) main street red/side street yellow.

For each of the states, we have corresponding debug message. For instance, in the first state, the debug message must be ”Mg Sr” to indicate that the main street is green and the side street is yellow. Using UART, we will be able to send and receive the right information by following the frame presented in @fig-UARTframe.

#figure(
  table(
    columns: (auto, auto, 1fr),
    inset: 5pt,
    [*Bit*], [*Value*], [*Meaning*],
    [idle], [1], [Line idle],
    [start], [0], [Start of a frame],
    [d0 to d7], [data], [The byte, LSB first],
    [stop], [1], [End of the frame],
  ),
  caption: [UART frame (8N1)],
)<fig-UARTframe>

#figure(
  table(
    columns: (auto, auto, auto),
    inset: 5pt,
    [*Traffic light state*], [*Message*], [*Bytes (hex)*],
    [Main green, side red], [`Mg Sr` + CR], [`4D 67 20 53 72 0D`],
    [Main yellow, side red], [`My Sr` + CR], [`4D 79 20 53 72 0D`],
    [Main red, side green], [`Mr Sg` + CR], [`4D 72 20 53 67 0D`],
    [Main red, side yellow], [`Mr Sy` + CR], [`4D 72 20 53 79 0D`],
  ),
  caption: [Debug messages],
)

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    inset: 5pt,
    [*Port*], [*Name*], [*Description*], [*On the board*],
    [Input], [`GClock`], [Global clock, 100 MHz], [`CLK100MHZ` (E3)],
    [Input], [`GReset`], [Global reset, active low], [`CPU_RESETN` (C12)],
    [Input], [`SSCS`], [Side street car sensor], [`BTNC` (N17)],
    [Input], [`SW1[3..0]`], [Main street green time], [`SW[3:0]`],
    [Input], [`SW2[3..0]`], [Side street yellow time], [`SW[7:4]`],
    [Input], [`RxD`], [Serial input from the PC], [`UART_TXD_IN` (C4)],
    [Output], [`TxD`], [Serial output to the PC], [`UART_RXD_OUT` (D4)],
    [Output], [`MSTL[2..0]`], [Main street light (green, yellow, red)], [`LED16` (G, B, R)],
    [Output], [`SSTL[2..0]`], [Side street light (green, yellow, red)], [`LED17` (G, B, R)],
    [Output], [`AN[7..0]`, `SEG[6..0]`], [Seven-segment display (`BCD1` on AN0, `BCD2` on AN4)], [`AN`, `CA` to `CG`],
  ),
  caption: [Input/output specification],
)

#fig("docs/system_diagram.svg", [Block diagram of the system], width: 60%)

For each of the states, we have a corresponding debug message. For instance, in the first state, the debug message must be "Mg Sr" to indicate that the main street is green and the side street is red. Using UART, we will be able to send and receive the right information by following the frame presented in @fig-UARTframe.

= Discussion of Algorithmic Solution

#fig("docs/flowchart.svg", [Flowchart of the UART controller], width: 30%)

The system has three blocks. The traffic light from Lab 3 runs the lights and gives its state in one-hot. The UART controller plays the role of the microcontroller from figure 9 of the manual. It watches the state, and when it changes, it sends the debug message. The UART sends and receives the bytes on TxD and RxD. The controller and the UART talk through Select, Address, R/W and the data bus.

To solve the problem, we need a baud rate generator for the 8 baud rates of the SCCR, a transmitter and a receiver for the 8N1 frame, the registers and the address decoder from table 3, and a controller that sends the 6 bytes of the message every time the light changes.

== Baud Rate Generator

To design the baud rate generator, we simply used three control bits in the SCCR which gives us a choice of 8 baud rates as shown in @tab-baud. This generator run on 307 200Hz compare to the 100MHz of our board. So, the generator is clocked directly from the later instead of the system clock.

#figure(
  table(
    columns: 5,
    align: center,
    inset: 5pt,
    [*SEL*], [*Target baud*], [*Divisor (value in mux)*], [*BClkx8 = 100 MHz / (2 $times$ divisor)*], [*Baud = BClkx8 / 8*],
    [000], [38 400], [163], [306 748 Hz], [38 343],
    [001], [19 200], [325], [153 846 Hz], [19 230],
    [010], [9 600], [651], [76 805 Hz], [9 600],
    [011], [4 800], [1 302], [38 402 Hz], [4 800],
    [100], [2 400], [2 604], [19 201 Hz], [2 400],
    [101], [1 200], [5 208], [9 601 Hz], [1 200],
    [110], [600], [10 417], [4 800 Hz], [599],
    [111], [300], [20 833], [2 400 Hz], [300],
  ),
  caption: [Baud rates (table 2 of the manual)],
)<tab-baud>

A 15-bit counter counts the 100 MHz clock. When it reaches the divisor, it is reset and a T flip-flop toggles BClkx8, so one period of BClkx8 is 2 $times$ divisor cycles. A 4-bit counter clocked by BClkx8 gives BClk.

#fixme[In `tb_baudRate`, `BClkx8` and `BClk` stay at 0. The counter's `i_resetLow` is the comparator output (count $>=$ divisor), so the counter is held at 0 and never reaches the divisor. Also, `BClk = count(3)` of a 4-bit counter divides BClkx8 by 16, not 8. Once it is fixed, add a screenshot in the Simulation Results.]

== UART: Registers and Address Decoder

#fig("docs/uart_diagram.svg", [Inside the UART (`project_uart`)], width: 42%)

The UART is accessed through the address decoder. SCCR holds the control bits and SCSR holds the four status flags.

#figure(
  table(
    columns: 9,
    align: center,
    inset: 4pt,
    [*Bit*], [*7*], [*6*], [*5*], [*4*], [*3*], [*2*], [*1*], [*0*],
    [*SCCR*], [TIE], [RIE], [0], [0], [0], [SEL2], [SEL1], [SEL0],
    [*SCSR*], [TDRE], [RDRF], [0], [0], [0], [0], [OE], [FE],
  ),
  caption: [Control and status registers],
)

The decoder uses the three bits A1 A0 R/W (R/W = 1 is a read):

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*A1 A0 R/W*], [*Action*], [*Strobe*],
    [000], [TDR $<-$ bus (load TDR)], [`tdrLoad`],
    [001], [Bus $<-$ RDR (read RDR)], [],
    [010], [Bus $<-$ Z (open)], [],
    [011], [Bus $<-$ SCSR (read status)], [],
    [100, 110], [SCCR $<-$ bus], [`sccrLoad`],
    [101, 111], [Bus $<-$ SCCR], [],
  ),
  caption: [Address decoder (table 3 of the manual)],
)

$ "tdrLoad" = "Select" dot overline(A_1) dot overline(A_0) dot overline(R slash W), quad "sccrLoad" = "Select" dot A_1 dot overline(R slash W) $

*Interrupt* (section 5.5 of the manual):
$ "IRQ" = "TIE" dot "TDRE" + "RIE" dot ("RDRF" + "OE") $

#fixme[In `project_uart`: `int_scsrLoad` and `int_scsrIn` are never driven, so SCSR stays at 0; the flags from RX and TX (`o_rdrfSet`, `o_oeSet`, `o_feSet`, `o_tdreSet`) go into `int_sccrIn`, which the decoder also drives; `o_IRQ` is not driven; the decoder's `int_sel` is never assigned and `i_address` is 3 bits while the port is 2 bits. Reading RDR should also clear RDRF, OE and FE.]

== Receiver FSM Design

=== Problem Specification

#todo[3 to 4 sentences: the receiver is clocked by BClkx8 (8 cycles per bit). When RxD drops, the counter starts. The middle of the start bit is at count 4, so the data bits are sampled every 8 counts: 12, 20, ..., 68. At count 69 the byte is done and RDR is loaded.]

For the design of the receiver, we used a bi-state FSM. the two state the receiver will be in will either be waiting (idle) or Reading. By doing so, we were able to define the variable in @fig-rxVAR.

#figure(
  table(
    columns: (auto, 1fr),
    inset: 5pt,
    [*Variable*], [*Meaning*],
    [$y_1 y_0$], [State: Waiting = 01, Receiving = 10 (00 only right after reset)],
    [$R$], [`RxD`],
    [`count`], [7-bit counter of BClkx8 cycles, cleared in Waiting],
    [$S$], [Past the start bit: `count` $>=$ 5],
    [$Z$], [Middle of a bit: `count` mod 8 = 4 ($c_2 dot overline(c_1) dot overline(c_0)$)],
    [`done`], [Byte received: `count` $>=$ 69],
    [$F$], [`RDRF` from SCSR],
  ),
  caption: [Receiver variables],
)<fig-rxVAR>

=== State Diagram

#fig("docs/rx_state_diagram.svg", [Receiver state diagram], width: 75%)

=== State Table

#figure(
  table(
    columns: 5,
    align: center + horizon,
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[*Present state* $y_1 y_0$],
      table.cell(colspan: 4)[*Next state* $Y_1 Y_0$ ($R$ `done`)],
      [*00*], [*01*], [*11*], [*10*],
    ),
    [01 Waiting], [10], [XX], [XX], [01],
    [10 Receiving], [10], [01], [01], [10],
  ),
  caption: [Receiver state table],
)

#todo[1 sentence: why the X cells are don't cares (the counter is cleared in Waiting, so done cannot be 1).]

=== State Minimization and Assignment

#todo[1 to 2 sentences: Waiting and Receiving react to different inputs, so the FSM is minimal; two flip-flops, Waiting = 01, Receiving = 10.]

=== Design Equations

$ Y_1 = y_0 dot overline(R) + y_1 dot overline("done"), quad Y_0 = y_0 dot R + overline(y_0) dot ("count" = 0) + y_1 dot "done" $

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Output*], [*Action*], [*Equation*],
    [`rsrShift`], [Shift $R$ into RSR], [$y_1 dot Z dot S dot overline("done")$],
    [`rdrLoad`], [RDR $<-$ RSR], [$y_1 dot "done"$],
    [`feSet`], [Framing error], [$y_1 dot ("count" != 0) dot overline(R) dot overline(F)$],
    [`oeSet`], [Overrun], [$y_1 dot ("count" != 0) dot F$],
  ),
  caption: [Receiver outputs],
)

#fixme[`feSet` is 1 every time RxD = 0 during a byte (see @fig-rxctrl), and `oeSet` stays 1 during the whole byte when RDRF = 1. They should only be set at the end of the byte (FE when the stop bit is 0). `o_rdrfSet` of `project_uartRx` is not driven, so RDRF never goes to 1 (it should be `rdrLoad`). There is no synchronizer on RxD.]

=== Circuit Implementation

#todo[Add the receiver circuit (datapath and FSM) if needed.]

== Transmitter FSM Design

=== Problem Specification

#todo[2 to 3 sentences: writing TDR loads the byte; the transmitter copies TDR into the 10-bit TSR and shifts it out on TxD, one bit per BClk. The counter counts the bits (C = count $>=$ 9).]

#figure(
  table(
    columns: 4,
    align: center,
    inset: 5pt,
    [*TSR bit*], [*9*], [*8*], [*7 to 0*],
    [*Load value*], [0], [1 (stop)], [d7 to d0],
  ),
  caption: [TSR load value. `TxD` = TSR(0), the TSR shifts right with 1s coming in],
)

#todo[1 sentence: where the start bit comes from (bit 9 = 0 of the previous load, or the load during reset, ends up in TSR(0)).]

=== State Diagram

#fig("docs/tx_state_diagram.svg", [Transmitter state diagram], width: 70%)

=== State Table and State Assignment

#todo[1 sentence: the states react to different inputs, so the FSM is minimal; Waiting = 01, Load = 11, Send = 10, and 00 only right after reset.]

#figure(
  table(
    columns: 5,
    align: center + horizon,
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[*Present* $y_1 y_0$],
      table.cell(colspan: 4)[*Next* $Y_1 Y_0$ ($T$ $C$)],
      [*00*], [*01*], [*11*], [*10*],
    ),
    [00 Reset], [01], [01], [01], [01],
    [01 Waiting], [11], [11], [10], [10],
    [11 Load], [10], [10], [10], [10],
    [10 Send], [10], [01], [01], [10],
  ),
  caption: [Transmitter state and transition table ($T$ = `i_tdreRead`, $C$ = count $>=$ 9)],
)

=== Design Equations

$ Y_1 = y_0 + y_1 dot overline(C), quad Y_0 = overline(y_1) dot (overline(y_0) + overline(T)) + y_1 dot overline(y_0) dot C $
$ "loadTSR" = y_1 dot ("count" = 0), quad "shiftTSR" = "sending" = "cntEn" = y_1, quad "cntClr" = y_0 $
$ "tdreSet" = y_0 dot T + y_1 + overline(y_1) dot overline(y_0), quad "TxD" = overline(y_1) + "TSR"(0) $

#fixme[With only one byte written, the transmitter keeps sending it again and again (checked in simulation: after the byte, Waiting goes back to Send). It should stay in Waiting with TxD = 1 until TDR is written again.]

=== Circuit Implementation

#todo[Add the transmitter circuit (datapath and FSM) if needed.]

== UART Controller FSM Design

=== Problem Specification

#todo[2 to 3 sentences: the controller polls SCSR. When RDRF = 1 it reads RDR. When the light state changes, it saves it and writes the 6 bytes of the message into TDR, one each time TDRE = 1.]

=== State Diagram

#fig("docs/ctrl_state_diagram.svg", [UART controller state diagram], width: 75%)

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: center + horizon,
    inset: 5pt,
    [*State*], [*One-hot* $y_5 ... y_0$], [*A1 A0 R/W*], [*Action*],
    [S0 Idle], [000001], [011], [read SCSR],
    [S1 Polling], [000010], [011], [read SCSR, check RDRF and change],
    [S2 Init], [000100], [010], [save the light state, clear the counter],
    [S3 Wait TDRE], [001000], [011], [read SCSR, wait for TDRE],
    [S4 Load TDR], [010000], [000], [write the next byte into TDR, count + 1],
    [S5 Read RDR], [100000], [001], [read RDR (clears RDRF)],
  ),
  caption: [Controller states and bus signals],
)

=== Design Equations

With one-hot states, each next state is the OR of the arrows going into it, and each output is the OR of the states where it is 1.

$ Y_0 = y_1 dot overline("RDRF") dot overline("change") + y_4 dot "last" + y_5, quad Y_1 = y_0, quad Y_2 = y_1 dot overline("RDRF") dot "change" $
$ Y_3 = y_2 + y_3 dot overline("TDRE") + y_4 dot overline("last"), quad Y_4 = y_3 dot "TDRE", quad Y_5 = y_1 dot "RDRF" $
$ A_1 = 0, quad A_0 = y_0 + y_1 + y_2 + y_3, quad R slash W = y_0 + y_1 + y_3 + y_5 $

RDRF and TDRE are bits 6 and 7 of SCSR on the data bus. `change` is 1 when the light state is different from the saved state. The saved state resets to a value that is not MgSr, so a message is sent after reset. `last` is 1 when the 6th byte (CR) is written.

#figure(
  table(
    columns: 7,
    align: center,
    inset: 5pt,
    [*Count*], [*0*], [*1*], [*2*], [*3*], [*4*], [*5*],
    [*Byte*], [M (4D)], [main], [space (20)], [S (53)], [side], [CR (0D)],
  ),
  caption: [Message byte for each count. main and side are g (67), y (79) or r (72) from the saved light state],
)

=== Circuit Implementation

#todo[Add the controller circuit once it is implemented.]

= Discussion of Used Components

#todo[For each component, 1 to 2 sentences on what it does and how it is built (the marking scheme gives 12.5 marks for this). The code is in the appendix.]

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  [*project_topLevel*], [Top level and board pins.],
  [*project_uart_control*], [UART controller: one-hot FSM, polls SCSR, writes the messages, reads RDR.],
  [*project_uart*], [UART: SCCR, SCSR, baud rate generator, receiver, transmitter, address decoder.],
  [*uartAddressDecoder*], [Table 3: strobes, read mux and write decoder.],
  [*project_uartRx*, *project_uartRx_control*], [Receiver: 7-bit counter, RSR, RDR and the FSM.],
  [*project_uartTx*, *project_uartTx_control*], [Transmitter: TDR, TSR, bit counter and the FSM.],
  [*baudRate100Mhz*], [Baud rate generator (BClk, BClkx8).],
  [*lab3_trafficLightController*], [Lab 3 traffic light with a one-hot state output.],
  [*Building blocks*], [`register_nBit`, `shiftRegister`, `shiftRegisterSerial`, `binaryCounter_nBit`, `comparator_nbit`, `mux8_nBit`, `decoder8_1bit`, `decoder8_nBit`, `parity_nBit`, and the course `enARdFF_2` and `tFF`.],
)

= Discussion of Actual Solution

#todo[Explain how the whole design works together, from a light change to the message on TxD, and from a key on the PC to RDR (12.5 marks). The code is in the appendix.]

#todo[2 to 3 sentences: `project_topLevel` connects the clock, Lab 3, the seven-segment display, the UART controller and the UART. The pins are in the constraint file.]

#fixme[`project_topLevel.vhdl` does not compile: on line 131, the 8-bit `int_uartBus` is connected to the 2-bit `i_address`.]

= Discussion of Tool

#todo[1 to 2 sentences: GHDL and GTKWave for simulation (`sim.ps1` runs a testbench and opens GTKWave), Vivado for the Nexys A7-100T.]

= Discussion of Challenging Problems

#todo[A short list. Ideas: Lab 4 failed on the board; using BClk and BClkx8 as clocks; making the existing parts work with the async resets; the framing error flag; two clock domains between Lab 3 and the UART.]

= Simulation Results

== Baud Rate Generator

#shot("sim_baud", "tb_baudRate (after the fix)",
  [`tb_clock`, `tb_sel`, `tb_baud8`, `tb_baud`, `dut/int_count8`, `dut/int_count`],
  [BClkx8 and BClk for SEL = 000.])

== Transmitter

#fig("docs/images/sim_tx.png", [`tb_uartTx`: AA and then 99 are loaded into TDR. `d_tb` (TxD) follows `shouldbe_tb` on every bit, and the TSR shifts right with 1s coming in (1AA, 2D5, 36A, ...).])

#fig("docs/images/sim_txctrl.png", [`tb_uartTxControl`: Waiting (01), Load (11), then Send (10) while the counter goes from 0 to 9, then back to Waiting.])

== Receiver

#fig("docs/images/sim_rx.png", [`tb_uartRx`: the frame on `rxd_tb` is shifted into the RSR on each `i_shift`, and B3 is loaded into RDR at the end of the byte.])

#fig("docs/images/sim_rxctrl.png", [`tb_uartRxControl`: Waiting (01) goes to Receiving (10) when `data_tb` drops. `o_rsrshift` is high every 8 counts and `o_rdrload` at the end of the byte.])<fig-rxctrl>

== UART Controller and Whole System

#shot("sim_ctrl", "testbench of project_uart_control (after it is implemented)",
  [state $y_5 ... y_0$, `o_address`, `o_readWrite`, `io_data` (hex), count],
  [Polling, then the 6 bytes of a message written into TDR.])

#shot("sim_system", "testbench of project_topLevel (after it compiles)",
  [`TxD`, `MSTL`, `SSTL`, address, R/W, data (hex)],
  [After reset, `Mg Sr` + CR is sent on TxD.])

= Verification

#figure(
  table(
    columns: (11em, 1fr, auto),
    inset: 5pt,
    [*Testbench*], [*Cases*], [*Result*],
    [`tb_uartTx`], [Frames of AA and 99 checked bit by bit (`check_stream`)], [Pass],
    [`tb_uartTxControl`], [State sequence and counter (waveform)], [As expected],
    [`tb_uartRx`], [RDR = B3, then RDR = 00 (assertions)], [Pass],
    [`tb_uartRxControl`], [State sequence, RSR shift and RDR load (waveform)], [FE set too often],
    [`tb_baudRate`], [BClkx8 and BClk for SEL = 000], [No clock (to fix)],
    [`tb_registerParallel`, `tb_shiftRegister`, \ `tb_shiftRegisterSerial`, `tb_parity8`, \ `tb_clockFilter`], [Building blocks], [Pass],
  ),
  caption: [Verification summary],
)

== Live Demonstration

*Not done yet...*

= Discussion

#todo[2 to 3 sentences: what works in simulation (TX, RX), what still has to be fixed, and the limits (polling, IRQ not used).]

#todo[The marking scheme asks to explain any errors and any difference between the design and the implementation (10 marks). The red FIX notes above are the list: say which ones were fixed and which ones are still there, and why.]

= Appendix: VHDL Code

#todo[1 sentence: the Lab 3 and Lab 4 files are in the previous lab reports and in the submitted source files. Add `project_uart_control.vhdl` once it is done.]

#let codeFiles(files) = columns(2, gutter: 10pt)[
  #for f in files {
    block(sticky: true, above: 0.8em, below: 0.4em, text(style: "italic", weight: "bold", size: 10pt, f.split("/").last()))
    block(fill: luma(243), radius: 3pt, inset: 5pt, width: 100%, text(size: 6pt, raw(read(f).split("\n").filter(l => l.trim() != "").join("\n"), lang: "vhdl")))
  }
]

// == Project Files

// #codeFiles(("project_topLevel.vhdl", "project_uart.vhdl", "uartAddressDecoder.vhdl", "project_uartRx.vhdl", "project_uartRx_control.vhdl", "project_uartTx.vhdl", "project_uartTx_control.vhdl", "components/baudRateGen_100Mhz.vhdl"))

// == Components

// #codeFiles(("components/registerParallel_nBit.vhdl", "components/shiftRegisterParallel_nbit.vhdl", "components/shiftRegisterSerial_nbit.vhdl", "components/binaryCounter_nbit.vhdl", "components/comparator_nbit.vhdl", "components/oneBitComparator.vhdl", "components/mux8_nBit.vhdl", "components/decoder8_1bit.vhdl", "components/decoder8_nBit.vhdl", "components/enARdFF_2.vhdl", "components/tFF.vhdl"))
