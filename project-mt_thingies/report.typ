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

For each of the states, we have a corresponding debug message. For instance, in the first state, the debug message must be "Mg Sr" to indicate that the main street is green and the side street is red. Using UART, we will be able to send and receive the right information by following the frame presented in @fig-UARTframe.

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

#fig("docs/system_diagram.svg", [Block diagram of the system], width: 55%)

The system has three blocks. The traffic light from Lab 3 runs the lights and gives its state in one-hot. The UART controller plays the role of the microcontroller from figure 9 of the manual. It watches the state, and when it changes, it sends the debug message. The UART sends and receives the bytes on TxD and RxD. The controller and the UART talk through Select, Address, R/W and the data bus.

To solve the problem, we need a baud rate generator for the 8 baud rates of the SCCR, a transmitter and a receiver for the 8N1 frame, the registers and the address decoder from table 3, and a controller that sends the 6 bytes of the message every time the light changes.

= Discussion of Algorithmic Solution

#fig("docs/flowchart.svg", [Flowchart of the UART controller], width: 42%)

The flowchart shows what the controller does. It keeps reading SCSR. If a character came from the PC (RDRF = 1), it reads it first. If the light changed, it sends the 6 bytes of the message, one each time TDRE = 1, and then goes back to idle.

We made a few design choices. Everything except Lab 3 runs on the 100 MHz clock, and the baud rates are one-cycle enable pulses (`tick8` and `tick1`) instead of new clocks. We did this because our Lab 4 did not work on the board with derived clocks. The controller uses polling, so IRQ is made but not used. The data bus is split in two (data in and data out) because there is no tri-state inside the FPGA. We read "invert" in the manual as switching the case of the letters each time a character is received.

== Baud Rate Generator

To design the baud rate generator, we used the three SEL bits of the SCCR, which give us a choice of 8 baud rates as shown in @tab-baud. A 15-bit counter counts the 100 MHz clock up to period − 1 and then starts again, and each time it wraps it gives a one-cycle pulse `tick8`. One period is 2 $times$ divisor cycles, which is the BClkx8 of the manual. A 3-bit counter counts the `tick8` pulses, and `tick1` is every 8th one, so it is the BClk of the manual.

#figure(
  table(
    columns: 6,
    align: center,
    inset: 5pt,
    [*SEL*], [*Target baud*], [*Divisor*], [*Period (cycles)*], [*Value in mux*], [*Simulated baud*],
    [000], [38 400], [163], [326], [325], [38 343],
    [001], [19 200], [325], [650], [649], [19 230],
    [010], [9 600], [651], [1 302], [1 301], [9 600],
    [011], [4 800], [1 302], [2 604], [2 603], [4 800],
    [100], [2 400], [2 604], [5 208], [5 207], [2 400],
    [101], [1 200], [5 208], [10 416], [10 415], [1 200],
    [110], [600], [10 417], [20 834], [20 833], [599],
    [111], [300], [20 833], [41 666], [41 665], [300],
  ),
  caption: [Baud rates. Simulated baud = 100 MHz / (8 $times$ period), rounded down],
)<tab-baud>

$ "atTop" = ("count8" >= "period" - 1), quad "tick8" = "atTop" "(registered)", quad "tick1" = "tick8" dot c_2 c_1 c_0 $

== UART: Registers, Address Decoder and IRQ

#fig("docs/uart_diagram.svg", [Inside the UART (`project_uart`)], width: 42%)

The UART is accessed through the address decoder. SCCR holds the control bits, SCSR holds the four status flags. The receiver and the transmitter only send one-cycle "set" pulses, and the flags are cleared when the controller reads RDR or writes TDR.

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

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    inset: 5pt,
    [*ADDR*], [*R/W*], [*Action*], [*Strobe*],
    [00], [1], [Data out $<-$ RDR, clears RDRF, OE and FE], [`rdrRead`],
    [00], [0], [TDR $<-$ data in, clears TDRE], [`tdrLoad`],
    [01], [1], [Data out $<-$ SCSR], [],
    [01], [0], [Data out $<-$ 0 (no tri-state)], [],
    [1d], [1], [Data out $<-$ SCCR], [],
    [1d], [0], [SCCR $<-$ data in], [`sccrLoad`],
  ),
  caption: [Address decoder (table 3 of the manual)],
)

*Decoder strobes:*
$ "tdrLoad" = "Select" dot overline(A_1) dot overline(A_0) dot overline(R slash W), quad "rdrRead" = "Select" dot overline(A_1) dot overline(A_0) dot R slash W, quad "sccrLoad" = "Select" dot A_1 dot overline(R slash W) $

*Status flags* (TDRE is stored inverted so that it is 1 after reset):
$ "tdrFull"^+ = "tdrLoad" + "tdrFull" dot overline("setTDRE"), quad "TDRE" = overline("tdrFull") $
$ "RDRF"^+ = "setRDRF" + "RDRF" dot overline("rdrRead"), quad "OE"^+ = "setOE" + "OE" dot overline("rdrRead"), quad "FE"^+ = "setFE" + "FE" dot overline("rdrRead") $

*Interrupt* (section 5.5 of the manual):
$ "IRQ" = "TIE" dot "TDRE" + "RIE" dot ("RDRF" + "OE") $

#fig("docs/uart_circuit_flags.svg", [SCSR flags and IRQ logic], width: 80%)

== Receiver FSM Design

=== Problem Specification

The receiver waits for RxD to drop, then it samples the middle of each bit. It uses `tick8`, so there are 8 ticks in one bit. The counter ct1 counts the ticks and we take a sample when ct1 = 7. While waiting, ct1 is held at 4, so the first sample is 4 ticks after the drop, in the middle of the start bit, and then every 8 ticks after that. The counter ct2 counts the samples: 0 is the start bit, 1 to 8 are the data bits and 9 is the stop bit. RxD first goes through two flip-flops (synchronizer) because it comes from outside the FPGA.


For the design of the receiver, we used a two-state FSM. The receiver is either Waiting (idle) or Reading. With these two states, we defined the variables in @fig-rxVAR. 

#figure(
  table(
    columns: (auto, 1fr),
    inset: 5pt,
    [*Variable*], [*Meaning*],
    [$y_0$], [State: Waiting = 0, Read = 1],
    [$R$], [`RxD` after two synchronizer flip-flops],
    [$S$], [Sample now: `ct1 = 7`],
    [$Z$], [Start bit sample: `ct2 = 0`],
    [`stop`], [Stop bit sample: `ct2 = 9`],
    [$F$], [`RDRF` from SCSR],
    [$E$], [Exit Read: $S dot ("stop" + Z dot R)$],
  ),
  caption: [Receiver variables],
)<fig-rxVAR>



=== State Diagram

#fig("docs/rx_state_diagram.svg", [Receiver state diagram], width: 60%)

=== State Table

#figure(
  table(
    columns: 5,
    align: center + horizon,
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[*Present state*],
      table.cell(colspan: 4)[*Next state* ($R E$)],
      [*00*], [*01*], [*11*], [*10*],
    ),
    [Waiting], [Read], [X], [X], [Waiting],
    [Read], [Read], [Waiting], [Waiting], [Read],
  ),
  caption: [Receiver state table],
)

The X cells are don't cares because ct1 is held at 4 in Waiting, so $S$ and $E$ cannot be 1 in that state.

=== State Minimization and Assignment

Waiting and Read do not react to the same inputs, so they cannot be merged and the FSM is already minimal. We only need one flip-flop: Waiting = 0 and Read = 1.

=== Transition Table and Design Equations

#grid(
  columns: 2,
  gutter: 12pt,
  figure(
    table(
      columns: 5,
      align: center,
      inset: 5pt,
      [$y_0$ / $R E$], [*00*], [*01*], [*11*], [*10*],
      [*0*], [1], [d], [d], [0],
      [*1*], [1], [0], [0], [1],
    ),
    caption: [Transition table],
  ),
  figure(
    kmap([$y_0$ / $R E$], ("00", "01", "11", "10"), (
      ([*0*], [1], [d], [d], [0]),
      ([*1*], [1], [0], [0], [1]),
    )),
    caption: [K-map of $Y_0$],
  ),
)

$ Y_0 = overline(R) dot overline(E) + y_0 dot overline(E), quad overline(E) = overline(S) + overline("stop") dot (overline(Z) + overline(R)) $

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Output*], [*Action*], [*Equation*],
    [`ldCt1`, `clrCt2`], [Hold `ct1` at 4 and `ct2` at 0], [$overline(y_0)$],
    [`incCt2`], [Count one sample], [$y_0 dot S$],
    [`shift`], [Shift $R$ into RSR], [$y_0 dot S dot overline("stop")$],
    [`loadRDR`], [Good byte: RDR $<-$ RSR, set RDRF], [$y_0 dot S dot "stop" dot R dot overline(F)$],
    [`setFE`], [Stop bit is 0], [$y_0 dot S dot "stop" dot overline(R) dot overline(F)$],
    [`setOE`], [RDR not read yet], [$y_0 dot S dot "stop" dot F$],
  ),
  caption: [Receiver outputs (Mealy, ANDed with `tick8`)],
)

=== Circuit Implementation

#fig("docs/rx_circuit_datapath.svg", [Receiver datapath (`project_uartRx`)], width: 82%)

#fig("docs/rx_circuit_fsm.svg", [Receiver FSM (`project_uartRx_control`)], width: 70%)

== Transmitter FSM Design

=== Problem Specification

When the controller writes TDR, TDRE goes to 0. The transmitter then copies TDR into the 10-bit TSR, sets TDRE back to 1 so the next byte can be written, and shifts the frame out on TxD, one bit per `tick1`. A counter counts the bits that were sent, and $C$ = count(3) tells the FSM that the frame is done.

#figure(
  table(
    columns: 4,
    align: center,
    inset: 5pt,
    [*TSR bit*], [*9*], [*8 to 1*], [*0*],
    [*Content*], [1 (stop)], [d7 to d0], [0 (start)],
  ),
  caption: [TSR after a load. `TxD` = TSR(0)],
)

=== State Diagram

#fig("docs/tx_state_diagram.svg", [Transmitter state diagram], width: 60%)

=== State Table and State Assignment

The three states react to different inputs, so the FSM is minimal. We use two flip-flops: Waiting = 00, Load = 01, Send = 10, and 11 is not used.

#figure(
  table(
    columns: 5,
    align: center + horizon,
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[*Present* $y_1 y_0$],
      table.cell(colspan: 4)[*Next* $Y_1 Y_0$ (TDRE $C$)],
      [*00*], [*01*], [*11*], [*10*],
    ),
    [00 Waiting], [01], [XX], [XX], [00],
    [01 Load], [10], [10], [10], [10],
    [11 unused], [XX], [XX], [XX], [XX],
    [10 Send], [10], [00], [00], [10],
  ),
  caption: [Transmitter state and transition table],
)

=== Design Equations

#grid(
  columns: 2,
  gutter: 12pt,
  figure(
    kmap([$y_1 y_0$ / TDRE $C$], ("00", "01", "11", "10"), (
      ([*00*], [0], [X], [X], [0]),
      ([*01*], [1], [1], [1], [1]),
      ([*11*], [X], [X], [X], [X]),
      ([*10*], [1], [0], [0], [1]),
    )),
    caption: [$Y_1$],
  ),
  figure(
    kmap([$y_1 y_0$ / TDRE $C$], ("00", "01", "11", "10"), (
      ([*00*], [1], [X], [X], [0]),
      ([*01*], [0], [0], [0], [0]),
      ([*11*], [X], [X], [X], [X]),
      ([*10*], [0], [0], [0], [0]),
    )),
    caption: [$Y_0$],
  ),
)

$ Y_1 = y_0 + y_1 dot overline(C), quad Y_0 = overline(y_1) dot overline(y_0) dot overline("TDRE") $
$ "loadTSR" = "setTDRE" = y_0 dot "tick1", quad "shift" = "cntEn" = y_1 dot "tick1", quad "cntClr" = overline(y_1), quad "TxD" = overline(y_1) + "TSR" (0) $

=== Circuit Implementation

#fig("docs/tx_circuit_datapath.svg", [Transmitter datapath (`project_uartTx`)], width: 82%)

#fig("docs/tx_circuit_fsm.svg", [Transmitter FSM (`project_uartTx_control`)], width: 70%)

== UART Controller FSM Design

=== Problem Specification

The controller plays the role of the microcontroller. It polls SCSR all the time. When RDRF = 1, it reads RDR to clear it. When the light state changes, it saves the new state and writes the 6 bytes of the message into TDR, one each time TDRE = 1. Every character received from the PC also toggles "invert", so the letters of the next messages are sent in the opposite case.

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
    [S2 Init], [000100], [010], [save the light state, clear the counter (no access)],
    [S3 Wait TDRE], [001000], [011], [read SCSR, wait for TDRE],
    [S4 Load TDR], [010000], [000], [write the next byte into TDR, count + 1],
    [S5 Read RDR], [100000], [001], [read RDR (clears RDRF), toggle invert],
  ),
  caption: [Controller states and bus signals],
)

We used one-hot because the FSM has 6 states and it makes the equations very simple. S0 is stored inverted in its flip-flop, so that the reset puts the FSM in S0.

=== Design Equations

With one-hot states, each next state is the OR of the arrows going into it, and each output is the OR of the states where it is 1.

$ Y_0 = y_1 dot overline("RDRF") dot overline("change") + y_4 dot "last" + y_5, quad Y_1 = y_0, quad Y_2 = y_1 dot overline("RDRF") dot "change" $
$ Y_3 = y_2 + y_3 dot overline("TDRE") + y_4 dot overline("last"), quad Y_4 = y_3 dot "TDRE", quad Y_5 = y_1 dot "RDRF" $
$ "Select" = 1, quad A_1 = 0, quad A_0 = y_0 + y_1 + y_2 + y_3, quad R slash W = y_0 + y_1 + y_3 + y_5 $

RDRF and TDRE are bits 6 and 7 of SCSR on the data bus. The light state comes from Lab 3 on a slower clock, so it goes through two flip-flops first, and we only use it when both agree (`stable`). `change` is 1 when the light state is different from the saved state. The saved state resets to 11, so a message is sent right after reset.

$ "change" = "stable" dot ("light" != "saved"), quad "last" = "count"_2 dot "count"_0 quad ("count" = 5) $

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

When invert = 1, bit 5 of the letters is flipped, which switches between upper and lower case (M = 4D, m = 6D). The space and CR are not changed.

= Discussion of Used Components

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  [*project_topLevel*], [Top level. It connects all the blocks below to the pins of the board.],
  [*project_uart_control*], [UART controller. One-hot FSM with 6 flip-flops, a 3-bit counter for the bytes, two muxes for the light letters and one for the message.],
  [*project_uart*], [UART. It holds SCCR, the SCSR flags (TDRE, RDRF, OE, FE) and IRQ, and connects the baud rate generator, the receiver, the transmitter and the address decoder.],
  [*uartAddressDecoder*], [Table 3. It makes the strobes (`tdrLoad`, `rdrRead`, `sccrLoad`) and a mux picks RDR, SCSR or SCCR for the data out.],
  [*project_uartRx*, *project_uartRx_control*], [Receiver. Synchronizer, ct1, ct2, the RSR shift register, RDR and the 2-state FSM.],
  [*project_uartTx*, *project_uartTx_control*], [Transmitter. TDR, the 10-bit TSR, the bit counter and the 3-state FSM.],
  [*baudRate100Mhz*], [Baud rate generator. A mux with the 8 values, a 15-bit counter and a 3-bit counter for `tick8` and `tick1`.],
  [*lab3_trafficLightController*], [The traffic light from Lab 3, with its state in one-hot as an output.],
  [*counterN_clr*, *counter3_ld*, *counter4_clr*], [Counters made of `enARdFF_2` with an enable and a synchronous clear or load.],
  [*register_nBit*, *shiftRegisterSerial*], [Register with load, and shift register for the RSR.],
  [*mux8_nBit*, *comparator_nbit*], [8-input mux and comparator.],
  [*enARdFF_2*, *clk_div*, *debouncer*, *sevenSeg*], [Given in the course: D flip-flop with enable and async reset, clock divider, debouncer and seven-segment display.],
)

The code of every file is in the appendix.

= Discussion of Actual Solution

`project_topLevel` connects everything. `clk_div` makes the 1 Hz clock for Lab 3 and the 1 kHz clock for the seven-segment display. The car sensor goes through the debouncer. The UART controller and the UART run on the 100 MHz board clock.

When the light changes, Lab 3 gives its new state in one-hot. The controller sees the change, saves the state and writes "M" into TDR. The transmitter copies it into the TSR and sends it on TxD at 38 400 baud, then TDRE goes back to 1 and the controller writes the next byte, until the CR. When a key is pressed on the PC, the receiver puts the byte in RDR and sets RDRF. The controller reads RDR, which clears RDRF, and toggles invert. The pins are in `pin_map.xdc`.

= Discussion of Tool

We used GHDL to simulate and GTKWave to look at the waveforms. The script `sim.ps1` runs a testbench and opens GTKWave, and `make -f Makefile.check check` runs all the testbenches. We used Vivado to make the bitstream for the Nexys A7-100T.

= Discussion of Challenging Problems

- Our Lab 4 did not work on the board because of derived clocks. So here, everything runs on one clock and the baud rates are enable pulses.
- The baud rate was twice too fast at first, because we forgot that one period of BClkx8 is 2 $times$ divisor.
- We had two versions of the design and merging them gave compile errors, signals driven twice and the UART on the wrong clock.
- The one-hot controller did not start at first, because all the flip-flops reset to 0. We fixed it by storing S0 inverted.
- Lab 3 and the UART are on different clocks, so we added two flip-flops on the light state.

= Simulation Results

== Baud Rate Generator

#fig("docs/images/sim_baud_detail.png", [The counter wraps at `0145` (325) and `tick8` is high for one clock.])

#fig("docs/images/sim_baud_overview.png", [`tick8` every 3.26 µs and `tick1` on every 8th one.])

== UART (bus, transmitter and receiver)

#fig("docs/images/sim_uart_tx.png", [`tb_project_uart`: the CPU reads SCSR, then writes `H` and `i` into TDR. TDRE goes to 0, the TSR shifts right and the two frames go out on TxD.])

#fig("docs/images/sim_uart_rx.png", [`tb_project_uart`: `A` (41) arrives on RxD. ct2 counts the samples, the RSR fills up, RDRF goes to 1 and the CPU reads 41 from RDR, which clears RDRF.])

#fig("docs/images/sim_uart_flags.png", [`tb_project_uart`: a byte with a bad stop bit sets FE. Then two bytes arrive without reading RDR, so OE is set and RDR keeps the first byte.])

#fig("docs/images/sim_uart_irq.png", [`tb_project_uart`: IRQ goes to 1 when RIE = 1 and RDRF = 1, and when TIE = 1 and TDRE = 1.])

```
PASS SCSR after reset (TDRE = 1) = 10000000
PASS SCCR after reset (38 400 baud) = 00000000
PASS IRQ = 0 with TIE = RIE = 0
PASS TxD byte 0 = 01001000
PASS TxD byte 1 = 01101001
PASS SCSR after 'A' (RDRF = 1) = 11000000
PASS RDR = 'A' = 01000001
PASS SCSR after reading RDR (RDRF = 0) = 10000000
PASS SCSR after a bad stop bit (FE = 1) = 10000001
PASS SCSR after reading RDR (FE cleared) = 10000000
PASS SCSR after 2 bytes, no read (RDRF = 1, OE = 1) = 11000010
PASS IRQ = 1 with RIE = 1 and RDRF = 1
PASS RDR keeps the first byte 'B' = 01000010
PASS IRQ = 0 after reading RDR
PASS IRQ = 1 with TIE = 1 and TDRE = 1
cpu done, 0 failure(s)
```

== UART Controller

#fig("docs/images/sim_ctrl_write.png", [`tb_project_uart_control`: in S3 (001000) the controller reads SCSR. When TDRE = 1 (80), it goes to S4 (010000), writes `g` into TDR and the count goes up, then back to S3.])

#fig("docs/images/sim_ctrl_overview.png", [`tb_project_uart_control`: three messages. Each character received on RxD toggles invert, so the second message is in the opposite case.])

```
PASS message 1: "Mg Sr" + CR
PASS message 2: "mY sR" + CR
PASS message 3: "Mr Sg" + CR
done, 0 failure(s)
```

== Whole System

#fig("docs/images/sim_system.png", [`tb_project_topLevel`: after reset, the lights are main green / side red and the controller writes the message into TDR. "Mg Sr" + CR goes out on TxD.])

```
PASS lights after reset: main green, side red
PASS byte 0: 'M'
PASS byte 1: 'g'
PASS byte 2: ' '
PASS byte 3: 'S'
PASS byte 4: 'r'
PASS byte 5: CR
done, 0 failure(s)
```

= Verification

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Testbench*], [*Cases*], [*Result*],
    [`tb_baudRate`], [All 8 SEL values: `tick8` and `tick1` periods], [Pass (8/8)],
    [`tb_project_uart`], [SCSR/SCCR after reset, transmit through TDR, receive through RDR, framing error, overrun, IRQ], [Pass (15/15)],
    [`tb_project_uart_control`], [Three messages, invert on and off], [Pass (3/3)],
    [`tb_project_topLevel`], [Lights after reset, first message at 38 400 baud], [Pass (7/7)],
  ),
  caption: [Verification summary],
)

All the testbenches pass, so the design works in simulation.

== Live Demonstration

*Not done yet...*

= Discussion

Every testbench passes. The UART sends and receives at the right baud rate, the flags work, and the controller sends the right message every time the light changes. We still have to show it on the board.

There are a few limits. IRQ is made but the controller uses polling. The Load state of the transmitter adds one idle bit between bytes, so one byte takes 11 bit times instead of 10. "Invert" is how we understood the manual. The PS/2 keyboard from Lab 4 is not used. Compared to our first version, we changed the design so that everything runs on one clock, because the first version used the baud rates as clocks and could not pass the bytes between the clocks.

= Appendix: VHDL Code

Lab 3 and the course files (`clk_div`, `debouncer`, `sevenSeg`) are in the submitted source files.

#let codeFiles(files) = columns(2, gutter: 10pt)[
  #for f in files {
    block(sticky: true, above: 0.8em, below: 0.4em, text(style: "italic", weight: "bold", size: 10pt, f.split("/").last()))
    block(fill: luma(243), radius: 3pt, inset: 5pt, width: 100%, text(size: 6pt, raw(read(f).split("\n").filter(l => l.trim() != "").join("\n"), lang: "vhdl")))
  }
]

== Project Files

#codeFiles(("project_topLevel.vhdl", "project_uart_control.vhdl", "project_uart.vhdl", "uartAddressDecoder.vhdl", "project_uartRx.vhdl", "project_uartRx_control.vhdl", "project_uartTx.vhdl", "project_uartTx_control.vhdl", "components/baudRateGen_100Mhz.vhdl"))

== Components

#codeFiles(("components/counterN_clr.vhdl", "components/counter3_ld.vhdl", "components/counter4_clr.vhdl", "components/registerParallel_nBit.vhdl", "components/shiftRegisterSerial_nbit.vhdl", "components/mux8_nBit.vhdl", "components/comparator_nbit.vhdl", "components/oneBitComparator.vhdl", "components/enARdFF_2.vhdl"))
