// CEG3155 Project report: UART Design

// ---------- helpers ----------

#let todo(body) = box(fill: yellow.lighten(50%), inset: (x: 3pt, y: 1pt), outset: (y: 2pt))[*TODO:* #body]

#let fig(path, caption, width: 100%) = figure(image(path, width: width), caption: caption)

// one VHDL file in the appendix (two columns, small font)
#let code(path, lang: "vhdl") = {
  let name = path.split("/").last()
  block(above: 1.2em, below: 0.6em, text(style: "italic", weight: "bold", size: 11pt, name))
  columns(2, gutter: 10pt, text(size: 8pt, raw(read(path), lang: lang, block: true)))
}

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
    *Experiment Date:* \
    *Submission Date:*
  ]
  #v(3em)
]

#set page(numbering: "-1-", number-align: center)
#counter(page).update(1)

#outline(title: [Table of content], depth: 2)

#pagebreak()

// ---------- report ----------

= Introduction

The goal of this project is to design and test a complete UART in VHDL, with a transmitter, a receiver and a baud rate generator. The UART is added to the traffic light controller from Lab 3, so every time the lights change, a debug message is sent to the PC and shown in a serial terminal.

= Problem Discussion

A UART sends data one bit at a time, without sending a clock. Because of that, the receiver samples the line 8 times per bit and reads each bit in its middle. In this project, the link runs at 38 400 baud with 8 data bits, no parity and 1 stop bit (8N1).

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
)

Each state of the traffic light has its own message. Every message is 6 bytes long and ends with a carriage return (CR, `0D`).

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
    [Input], [`SW2[3..0]`], [Side street time], [`SW[7:4]`],
    [Input], [`RxD`], [Serial input from the PC], [`UART_TXD_IN` (C4)],
    [Output], [`TxD`], [Serial output to the PC], [`UART_RXD_OUT` (D4)],
    [Output], [`MSTL[2..0]`], [Main street light (green, yellow, red)], [`LED16` (G, B, R)],
    [Output], [`SSTL[2..0]`], [Side street light (green, yellow, red)], [`LED17` (G, B, R)],
    [Output], [`AN[7..0]`, `SEG[6..0]`], [Seven-segment display (`BCD1`, `BCD2`)], [`AN`, `CA` to `CG`],
  ),
  caption: [Input/output specification],
)

= System Design

#fig("docs/system_diagram_mermaid.svg", [Block diagram of the system], width: 70%)

#fig("docs/flowchart.svg", [Flowchart of the solution], width: 80%)

The traffic light from Lab 3 is used without any change. The message sender acts like the microcontroller: it watches the lights and, when they change, it writes the 6 bytes of the message into the transmitter. The TX mux lets the transmitter also send back (echo) the bytes received from the PC.

A few choices were made to keep the design simple. The sender uses polling: it waits for `TDRE = 1` before each write, and it is connected directly to the transmitter instead of going through the registers and the address decoder. Every UART register runs on the 100 MHz clock, and the slower rates (`tick8` and `tick1`) are one-cycle enable pulses instead of clocks. Finally, the baud rate is fixed at 38 400 (`SEL = 000`).

= Baud Rate Generator

In Table 2 of the manual, `BClkx8` toggles every _divisor_ cycles, so one full period is $2 times$ the divisor. The generator counts from 0 to $"period" - 1$ and gives a one-cycle `tick8` pulse every time it wraps. A second counter counts the `tick8` pulses, and every 8th one also gives a `tick1` pulse.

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
)

*Equations:*
$ "atTop" = ("count8" >= "period" - 1), quad "tick8" = "atTop" "(registered)" $
$ "tick1" = "tick8" dot c_2 c_1 c_0 $

The period $- 1$ values are stored directly in the mux, so no subtractor is needed.

= Receiver FSM Design

== Problem Specification

The receiver waits for `RxD` to drop, and then it takes one sample in the middle of every bit. Two counters are used. `ct1` counts the ticks inside a bit, and a sample is taken when it reaches 7. `ct2` counts the samples: 0 is the start bit, 1 to 8 are the data bits and 9 is the stop bit. While waiting, `ct1` is held at 4, so the first sample comes 4 ticks after the drop, which is the middle of the start bit.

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
    [$F$], [`RDRF`, the receive data register is full],
    [$E$], [Exit Read: $S dot ("stop" + Z dot R)$],
  ),
  caption: [Receiver variables],
)

== State Diagram

#fig("docs/rx_state_diagram.svg", [Receiver state diagram], width: 80%)

== State Table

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
  caption: [Receiver state table. In Waiting, `ct1` is held at 4, so $S = 0$ and $E = 1$ cannot happen],
)

== State Minimization

Waiting only reacts to $R$ and Read only reacts to $E$, so $Pi_1 = ("Waiting")("Read")$ and the FSM is already minimal.

== State Assignment

With two states, one flip-flop is enough: Waiting is $y_0 = 0$ and Read is $y_0 = 1$.

== Transition Table

#figure(
  table(
    columns: 5,
    align: center + horizon,
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[*Present* $y_0$],
      table.cell(colspan: 4)[*Next* $Y_0$ ($R E$)],
      [*00*], [*01*], [*11*], [*10*],
    ),
    [0], [1], [d], [d], [0],
    [1], [1], [0], [0], [1],
  ),
  caption: [Receiver transition table],
)

== Design Equations

#figure(
  kmap([$y_0$ / $R E$], ("00", "01", "11", "10"), (
    ([*0*], [1], [d], [d], [0]),
    ([*1*], [1], [0], [0], [1]),
  )),
  caption: [$Y_0$: groups $overline(R) dot overline(E)$ and $y_0 dot overline(E)$],
)

*Next state:*
$ Y_0 = overline(R) dot overline(E) + y_0 dot overline(E) $
$ overline(E) = overline(S dot ("stop" + Z dot R)) = overline(S) + overline("stop") dot (overline(Z) + overline(R)) $

The state flip-flop is enabled by `tick8`, so the FSM only moves on a tick. The outputs are Mealy, and they are ANDed with `tick8` in the datapath.

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Output*], [*Action*], [*Equation*],
    [`ldCt1`], [Hold `ct1` at 4], [$overline(y_0)$],
    [`clrCt2`], [Hold `ct2` at 0], [$overline(y_0)$],
    [`incCt2`], [Count one sample], [$y_0 dot S$],
    [`shift`], [Shift $R$ into RSR (start and data bits)], [$y_0 dot S dot overline("stop")$],
    [`loadRDR`], [Good byte: copy RSR into RDR, set RDRF], [$y_0 dot S dot "stop" dot R dot overline(F)$],
    [`setFE`], [Framing error: stop bit is 0], [$y_0 dot S dot "stop" dot overline(R) dot overline(F)$],
    [`setOE`], [Overrun: RDR not read yet], [$y_0 dot S dot "stop" dot F$],
  ),
  caption: [Receiver outputs],
)

The start bit is also shifted into RSR, but the 8 data bits push it out, so RSR ends up holding only the data.

*Status flags* (one flip-flop each):
$ "RDRF"^+ = "tick8" dot "loadRDR" + "RDRF" dot overline("rdRDR") $
$ "OE"^+ = "tick8" dot "setOE" + "OE" dot overline("rdSCSR"), quad "FE"^+ = "tick8" dot "setFE" + "FE" dot overline("rdSCSR") $

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: center + horizon,
    inset: 5pt,
    [*Tick*], [*State*], [*ct1*], [*ct2*], [*Action*],
    [T0], [Waiting], [4], [0], [$R = 0$, go to Read],
    [T1 to T3], [Read], [4 to 6], [0], [Count],
    [T4], [Read], [7], [0], [Start bit sample ($Z$), shift],
    [T12 to T68], [Read], [7], [1 to 8], [Data samples d0 to d7, shift],
    [T76], [Read], [7], [9], [Stop bit: load RDR (or FE/OE), go to Waiting],
  ),
  caption: [Receiver frame timing (ticks of `tick8`)],
)

== Circuit Implementation

#fig("docs/rx_circuit_datapath.svg", [Receiver datapath (`uart_rx`). Every register is clocked by `GClock` and reset by `resetBar`.], width: 95%)

#fig("docs/rx_circuit_fsm.svg", [Receiver FSM next-state logic (`uart_rx_fsm`), $Y_0 = overline(E) dot (overline(R) + y_0)$], width: 90%)

= Transmitter FSM Design

== Problem Specification

When a byte is written into TDR, `TDRE` goes to 0. The transmitter then copies TDR into the 10-bit TSR and sets `TDRE` back to 1, so the next byte can already be written. The frame is shifted out one bit per `tick1`, and 1s come in from the left.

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

A 4-bit counter counts the shifts. Since it never goes past 8, $C = "count" (3)$.

== State Diagram

#fig("docs/tx_state_diagram.svg", [Transmitter state diagram], width: 80%)

== State Table and State Assignment

The three states react to different inputs, so the FSM is already minimal. Two flip-flops are used: Waiting is 00, Load is 01, Send is 10, and 11 is not used.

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
  caption: [Transmitter state and transition table. In Waiting the counter is held at 0, so $C = 1$ cannot happen],
)

== Design Equations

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

*Next state:*
$ Y_1 = y_0 + y_1 dot overline(C), quad Y_0 = overline(y_1) dot overline(y_0) dot overline("TDRE") $

*Outputs.* They are Moore outputs, and the ones that change a register are ANDed with `tick1`:
$ "loadTSR" = "setTDRE" = y_0 dot "tick1", quad "shift" = "cntEn" = y_1 dot "tick1", quad "cntClr" = overline(y_1) $
$ "TxD" = overline(y_1) + "TSR" (0) $

`TxD` is forced to 1 outside Send, so the line stays idle after reset. TDRE is stored inverted so that it is 1 after reset.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: center + horizon,
    inset: 5pt,
    [*Tick*], [*State change*], [*Count*], [*TxD after the tick*],
    [T0], [Waiting $->$ Load], [0], [1 (idle)],
    [T1], [Load $->$ Send, load TSR, TDRE = 1], [0], [start (0)],
    [T2 to T9], [Send, shift], [0 to 8], [d0 to d7],
    [T10], [Send $->$ Waiting ($C = 1$), shift], [8], [stop (1)],
  ),
  caption: [Transmitter frame timing (ticks of `tick1`). Load adds one idle bit, so one byte takes 11 bit periods],
)

== Circuit Implementation

#fig("docs/tx_circuit_datapath.svg", [Transmitter datapath (`uart_tx`)], width: 95%)

#fig("docs/tx_circuit_fsm.svg", [Transmitter FSM next-state logic (`uart_tx_fsm`), $Y_1 = y_0 + y_1 dot overline(C)$ and $Y_0 = overline(y_1) dot overline(y_0) dot overline("TDRE")$], width: 90%)

= Message Sender FSM Design

== Problem Specification

The state of the traffic light is rebuilt from the lights, so Lab 3 does not need to change:
$ s_1 = "MSTL" (0) "(main red)", quad s_0 = "MSTL" (1) + "SSTL" (1) "(a yellow light)" $

#figure(
  table(
    columns: 3,
    align: center,
    inset: 5pt,
    [*$s_1 s_0$*], [*State*], [*Message*],
    [00], [Main green], [`Mg Sr`],
    [01], [Main yellow], [`My Sr`],
    [10], [Side green], [`Mr Sg`],
    [11], [Side yellow], [`Mr Sy`],
  ),
  caption: [State code built from the lights],
)

The lights change on the 1 Hz clock, so the state goes through two synchronizer flip-flops and is only used when both agree. The register `prev` keeps the state of the last message, and $"change" = "stable" dot (s != "prev")$. `prev` resets to 11, so a message is also sent right after reset. The counter `idx` (0 to 5) chooses the byte, and $"last" = "idx" (2) dot "idx" (0)$.

#figure(
  table(
    columns: 7,
    align: center,
    inset: 5pt,
    [*idx*], [*0*], [*1*], [*2*], [*3*], [*4*], [*5*],
    [*Byte*], [`M`], [main letter], [space], [`S`], [side letter], [CR],
  ),
  caption: [Message mux. The letters come from `prev`: main = g, y, r, r and side = r, r, g, y for 00 to 11],
)

== State Diagram

#fig("docs/msg_state_diagram.svg", [Message sender state diagram], width: 80%)

== State Table and State Assignment

The Write state lasts only one clock. When the FSM is back in Wait, `TDRE` is already 0, so the same byte is never written twice.

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Present* $y_1 y_0$], [*Condition*], [*Next*],
    [00 Idle], [`change` = 0 / 1], [00 / 01],
    [01 Wait], [TDRE = 0 / 1], [01 / 10],
    [10 Write], [`last` = 0 / 1], [01 / 00],
    [11], [unused], [XX],
  ),
  caption: [Message sender state table],
)

== Design Equations

$ Y_1 = y_0 dot "TDRE", quad Y_0 = overline(y_1) dot overline(y_0) dot "change" + y_0 dot overline("TDRE") + y_1 dot overline("last") $
$ "loadPrev" = overline(y_1) dot overline(y_0) dot "change", quad "clrIdx" = "idle" = overline(y_1) dot overline(y_0), quad "write" = "incIdx" = y_1 $

= Top Level and Echo

The top level also uses the receiver for an echo: a byte received from the PC is sent back, so it shows on the terminal.

$ "echo" = "RDRF" dot "TDRE" dot "idle", quad "write"_"TX" = "write"_"msg" + "echo" $
$ "data"_"TX" = "echo" dot "RDR" + overline("echo") dot "data"_"msg", quad "rdRDR" = "echo" $

The echo only happens when the sender is idle, so the two never write at the same time.

= Discussion of Used Components

Everything is written in structural RTL VHDL. Only the course flip-flops and the course clock divider are behavioral.

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  [*project_topLevel*], [Top level: traffic light, message sender, baud rate generator, receiver, transmitter and echo, mapped to the Nexys A7 pins (`pin_map.xdc`).],
  [*uart_msg*, *uart_msg_fsm*], [Message sender: synchronizer, `prev` register, `idx` counter, message muxes and the 3-state FSM.],
  [*uart_tx*, *uart_tx_fsm*], [Transmitter: TDR, TDR-full flag, 10-bit TSR, bit counter and the 3-state FSM.],
  [*uart_rx*, *uart_rx_fsm*], [Receiver: synchronizer, `ct1`, `ct2`, RSR, RDR, flags and the 2-state FSM.],
  [*baudRate100Mhz*], [Baud rate generator: period mux, 16-bit counter, comparator, `tick8` register and 3-bit counter.],
  [*counterN_clr*], [n-bit up counter with enable and synchronous clear.],
  [*counter3_ld*], [3-bit up counter with synchronous load (`ct1`).],
  [*counter4_clr*], [4-bit up counter with synchronous clear (`ct2`), uses `adder4`.],
  [*comparator_nBit*], [n-bit unsigned comparator built from `oneBitComparator`.],
  [*mux8_nBit*], [8-input n-bit mux (baud periods and message bytes).],
  [*shiftRegisterSerial*], [Serial-in parallel-out shift register (RSR).],
  [*shiftRegister*], [Register with load (RDR).],
  [*Lab 3 blocks*], [`trafficLightController`, `sevenSeg`, `comparator4`, `counter4`, `adder4`, `hex_bcd_decoder` and the course `clk_div`, `debouncer`, `dec_7seg`.],
)

= Discussion of Tool

Everything was simulated with GHDL and the waveforms were viewed in GTKWave. A Makefile was used to run the testbenches (`make check` runs all of them). The design was then built in Vivado for the Nexys A7-100T.

= Discussion of Challenging Problems

- *Clocks:* Lab 4 worked in simulation but not on the board, mostly because of derived clocks. This time, everything runs on one clock with enable pulses.
- *Baud rate:* the first version was twice too fast, because the divisor is only for half a period. A bug in the comparator was also fixed: its top bit was driven twice.
- *Start bit:* in TX, the states only move on `tick1`, so the start bit lasts a full bit. In RX, `ct1` is held at 4 so the samples land in the middle of the bits.
- *Double write:* right after a write, TDRE stays at 1 for one clock. A separate one-clock Write state fixes this.
- *Two clocks:* the lights change on the 1 Hz clock, so a synchronizer is used to never read a half-changed state.

= Simulation Results

To keep the simulations short, the TX, RX and sender testbenches use a faster tick than the real one.

== Baud Rate Generator Simulation

#fig("docs/images/sim_baud_detail.png", [The counter wraps at `0145` (325) and `tick8` is high for one clock.])

#fig("docs/images/sim_baud_overview.png", [`tick8` comes every 3.26 µs and `tick1` comes on every 8th one, which gives 38 343 baud.])

== Transmitter Simulation

#fig("docs/images/sim_tx.png", [The FSM goes to Load ($y_0$) and then Send ($y_1$). TSR loads `29A` (stop, `4D`, start) and shifts it out while `count` goes from 1 to 8.])

== Receiver Simulation

#fig("docs/images/sim_rx_start.png", [`ct1` waits at 4, so the first sample is in the middle of the start bit. After that, a sample comes every 8 ticks.])

#fig("docs/images/sim_rx_byte.png", [RSR fills up to `55` while `ct2` counts from 1 to 9. At the stop bit, RDR loads `55` and RDRF goes to 1.])

== Message Sender Simulation

#fig("docs/images/sim_msg_start.png", [After reset, `prev` goes from 11 to 00 and the first byte (`4D`) is written.])

#fig("docs/images/sim_msg_overview.png", [Each time the lights change, a new 6-byte message is written.])

== System Simulation

This testbench runs the whole system at 38 400 baud. It checks the first message, and then it sends `A` and `b` to check the echo.

#fig("docs/images/sim_system.png", [`Mg Sr` + CR is sent after reset. Then each byte received on `RxD` is sent back on `TxD`.])

Testbench output:

```
PASS byte 0: 'M'
PASS byte 1: 'g'
PASS byte 2: ' '
PASS byte 3: 'S'
PASS byte 4: 'r'
PASS byte 5: CR
PASS byte 6: 'A'
PASS byte 7: 'b'
done, 0 failure(s)  (bytes 0-5: first message, 6-7: echo)
```

The bytes are 287 µs apart, which is 11 bits at 38 400 baud.

= Verification

#figure(
  table(
    columns: (auto, 1fr, auto),
    inset: 5pt,
    [*Testbench*], [*Cases*], [*Result*],
    [`tb_baudRate`], [All 8 SEL values: `tick8` and `tick1` periods], [Pass (8/8)],
    [`tb_uart_tx`], [Idle after reset, then the 6 bytes of `Mg Sr` + CR, each checked bit by bit], [Pass (7/7)],
    [`tb_uart_rx`], [Two bytes, RDRF clear, false start, overrun, flag clear, framing error], [Pass (7/7)],
    [`tb_uart_msg`], [Four light states, each message checked byte by byte], [Pass (4/4)],
    [`tb_project_topLevel`], [Full system at 38 400 baud: first message after reset, echo of `A` and `b`], [Pass (8/8)],
  ),
  caption: [Verification summary],
)

= Demonstration

*Not done yet...*

= Discussion

Every testbench passes, including the whole system at the real baud rate. The design still has some limits: there are no SCCR/SCSR registers or address decoder, the baud rate is fixed, OE and FE are not shown on the board, and the Load state adds one idle bit per byte.

= Appendix: VHDL Code

Only the main files are shown here. All the other files are in the submitted source files.

#columns(2, gutter: 10pt)[
  #for f in (
    "uart_rx_fsm.vhdl",
    "uart_rx.vhdl",
    "uart_tx_fsm.vhdl",
    "uart_tx.vhdl",
    "uart_msg_fsm.vhdl",
    "uart_msg.vhdl",
    "components/baudRateGen_100Mhz.vhdl",
    "project_topLevel.vhdl",
  ) {
    block(sticky: true, above: 0.8em, below: 0.4em, text(style: "italic", weight: "bold", size: 10pt, f.split("/").last()))
    block(fill: luma(243), radius: 3pt, inset: 5pt, width: 100%, text(size: 6pt, raw(read(f).split("\n").filter(l => l.trim() != "").join("\n"), lang: "vhdl")))
  }
]