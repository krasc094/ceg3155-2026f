library ieee;
use ieee.std_logic_1164.all;

-- debuggable traffic light controller (figure 9)
--   lab 3 traffic light on the 1 Hz clock (as in lab 3)
--   UART FSM + UART on the 100 MHz clock
entity project_topLevel is
  port (
    GClock : in std_logic;                         -- CLK100MHZ
    GReset : in std_logic;                         -- CPU_RESETN, active low
    SSCS : in std_logic;                           -- BTNC
    SW1 : in std_logic_vector(3 downto 0);         -- SW[3:0]
    SW2 : in std_logic_vector(3 downto 0);         -- SW[7:4]
    RxD : in std_logic;                            -- UART_TXD_IN

    TxD : out std_logic;                           -- UART_RXD_OUT
    MSTL : out std_logic_vector(2 downto 0);       -- LED16: 2 = G, 1 = B (yellow), 0 = R
    SSTL : out std_logic_vector(2 downto 0);       -- LED17
    AN : out std_logic_vector(7 downto 0);         -- BCD1 on AN0, BCD2 on AN4
    SEG : out std_logic_vector(6 downto 0)         -- CA .. CG
  );
end project_topLevel;

architecture structural of project_topLevel is

  component clk_div is
    port (
      clock_100Mhz : in std_logic;
      clock_1MHz, clock_100KHz, clock_10KHz, clock_1KHz,
      clock_100Hz, clock_10Hz, clock_1Hz : out std_logic
    );
  end component;

  component debouncer is
    port (
      i_raw : in std_logic;
      i_clock : in std_logic;
      o_clean : out std_logic
    );
  end component;

  component lab3_trafficLightController is
    port (
      GClock : in std_logic;
      GReset : in std_logic;
      SSCS : in std_logic;
      MSC : in std_logic_vector(3 downto 0);
      SSC : in std_logic_vector(3 downto 0);
      MSTL : out std_logic_vector(2 downto 0);
      SSTL : out std_logic_vector(2 downto 0);
      BCD1 : out std_logic_vector(3 downto 0);
      BCD2 : out std_logic_vector(3 downto 0);
      o_state : out std_logic_vector(3 downto 0)
    );
  end component;

  component sevenSeg is
    port (
      i_clk : in std_logic;
      i_resetBar : in std_logic;
      i_bcd1 : in std_logic_vector(3 downto 0);
      i_bcd2 : in std_logic_vector(3 downto 0);
      o_an : out std_logic_vector(7 downto 0);
      o_seg : out std_logic_vector(6 downto 0)
    );
  end component;

  component project_uart_control is
    port (
      i_clock, i_resetBar : in std_logic;
      i_state : in std_logic_vector(3 downto 0);
      i_IRQ : in std_logic;
      o_select : out std_logic;
      o_address : out std_logic_vector(1 downto 0);
      o_rw : out std_logic;
      o_data : out std_logic_vector(7 downto 0);
      i_data : in std_logic_vector(7 downto 0)
    );
  end component;

  component project_uart is
    port (
      i_clock, i_resetBar : in std_logic;
      i_select : in std_logic;
      i_address : in std_logic_vector(1 downto 0);
      i_rw : in std_logic;
      i_data : in std_logic_vector(7 downto 0);
      o_data : out std_logic_vector(7 downto 0);
      i_RxD : in std_logic;
      o_TxD, o_IRQ : out std_logic
    );
  end component;

  signal int_1Hz, int_1kHz, int_car : std_logic;
  signal int_bcd1, int_bcd2 : std_logic_vector(3 downto 0);
  signal int_trafficLightState : std_logic_vector(3 downto 0);

  signal int_uartSelect, int_uartRW, int_uartIRQ : std_logic;
  signal int_uartAddress : std_logic_vector(1 downto 0);
  signal int_cpuToUart, int_uartToCpu : std_logic_vector(7 downto 0);

begin

  -- ==== lab 3 (1 Hz)
  clkDiv : clk_div
    port map (
      clock_100Mhz => GClock,
      clock_1MHz => open, clock_100KHz => open, clock_10KHz => open,
      clock_1KHz => int_1kHz,
      clock_100Hz => open, clock_10Hz => open,
      clock_1Hz => int_1Hz
    );

  deb : debouncer
    port map (i_raw => SSCS, i_clock => int_1Hz, o_clean => int_car);

  lab3: lab3_trafficLightController
    port map (
      GClock => int_1Hz,
      GReset => GReset,
      SSCS => int_car,
      MSC => SW1,
      SSC => SW2,
      MSTL => MSTL,
      SSTL => SSTL,
      BCD1 => int_bcd1,
      BCD2 => int_bcd2,
      o_state => int_trafficLightState
    );

  display : sevenSeg
    port map (
      i_clk => int_1kHz,
      i_resetBar => GReset,
      i_bcd1 => int_bcd1,
      i_bcd2 => int_bcd2,
      o_an => AN,
      o_seg => SEG
    );

  -- ==== UART FSM + UART (100 MHz)
  uartFsm: project_uart_control
    port map (
      i_clock => GClock,
      i_resetBar => GReset,
      i_state => int_trafficLightState,
      i_IRQ => int_uartIRQ,
      o_select => int_uartSelect,
      o_address => int_uartAddress,
      o_rw => int_uartRW,
      o_data => int_cpuToUart,
      i_data => int_uartToCpu
    );

  uart: project_uart
    port map (
      i_clock => GClock,
      i_resetBar => GReset,
      i_select => int_uartSelect,
      i_address => int_uartAddress,
      i_rw => int_uartRW,
      i_data => int_cpuToUart,
      o_data => int_uartToCpu,
      i_RxD => RxD,
      o_TxD => TxD,
      o_IRQ => int_uartIRQ
    );

end architecture structural;
