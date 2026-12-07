library ieee;
use ieee.std_logic_1164.all;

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
    AN : out std_logic_vector(7 downto 0);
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

  component trafficLightController is
    port (
      GClock : in std_logic;
      GReset : in std_logic;
      SSCS : in std_logic;
      MSC : in std_logic_vector(3 downto 0);
      SSC : in std_logic_vector(3 downto 0);
      MSTL : out std_logic_vector(2 downto 0);
      SSTL : out std_logic_vector(2 downto 0);
      BCD1 : out std_logic_vector(3 downto 0);
      BCD2 : out std_logic_vector(3 downto 0)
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

  component baudRate100Mhz is
    port (
      i_clk_100Mhz : in std_logic;
      i_resetBar : in std_logic;
      i_sel : in std_logic_vector(2 downto 0);
      o_tick1 : out std_logic;
      o_tick8 : out std_logic
    );
  end component;

  component uart_msg is
    port (
      i_clock, i_resetBar : in std_logic;
      i_mstl, i_sstl : in std_logic_vector(2 downto 0);
      i_tdre : in std_logic;
      o_write : out std_logic;
      o_data : out std_logic_vector(7 downto 0);
      o_idle : out std_logic
    );
  end component;

  component uart_rx is
    port (
      GClock, GReset : in std_logic;
      i_rxd : in std_logic;
      i_tick : in std_logic;
      i_rdRDR : in std_logic;
      i_rdSCSR : in std_logic;
      o_rdr : out std_logic_vector(7 downto 0);
      o_rdrf, o_oe, o_fe : out std_logic
    );
  end component;

  component uart_tx is
    port (
      i_clock, i_resetBar : in std_logic;
      i_tick1 : in std_logic;
      i_write : in std_logic;
      i_data : in std_logic_vector(7 downto 0);
      o_txd : out std_logic;
      o_tdre : out std_logic
    );
  end component;

  signal s_1Hz, s_1kHz, s_car : std_logic;
  signal s_mstl, s_sstl : std_logic_vector(2 downto 0);
  signal s_bcd1, s_bcd2 : std_logic_vector(3 downto 0);
  signal s_tick1, s_tick8 : std_logic;
  signal s_write, s_tdre : std_logic;
  signal s_data : std_logic_vector(7 downto 0);
  signal s_resetHigh, s_msgIdle, s_echo, s_rdrf : std_logic;
  signal s_rdr, s_txData : std_logic_vector(7 downto 0);
  signal s_txWrite : std_logic;

begin

  -- ==== traffic light (Lab 3)
  clkDiv : clk_div
    port map (
      clock_100Mhz => GClock,
      clock_1MHz => open, clock_100KHz => open, clock_10KHz => open,
      clock_1KHz => s_1kHz,
      clock_100Hz => open, clock_10Hz => open,
      clock_1Hz => s_1Hz
    );

  deb : debouncer
    port map (i_raw => SSCS, i_clock => s_1Hz, o_clean => s_car);

  lights : trafficLightController
    port map (
      GClock => s_1Hz,
      GReset => GReset,
      SSCS => s_car,
      MSC => SW1,
      SSC => SW2,
      MSTL => s_mstl,
      SSTL => s_sstl,
      BCD1 => s_bcd1,
      BCD2 => s_bcd2
    );

  display : sevenSeg
    port map (
      i_clk => s_1kHz,
      i_resetBar => GReset,
      i_bcd1 => s_bcd1,
      i_bcd2 => s_bcd2,
      o_an => AN,
      o_seg => SEG
    );

  MSTL <= s_mstl;
  SSTL <= s_sstl;

  -- ==== UART, 38400 baud (SEL = 000)
  baud : baudRate100Mhz
    port map (
      i_clk_100Mhz => GClock,
      i_resetBar => GReset,
      i_sel => "000",
      o_tick1 => s_tick1,
      o_tick8 => s_tick8
    );

  msg : uart_msg
    port map (
      i_clock => GClock,
      i_resetBar => GReset,
      i_mstl => s_mstl,
      i_sstl => s_sstl,
      i_tdre => s_tdre,
      o_write => s_write,
      o_data => s_data,
      o_idle => s_msgIdle
    );

  tx : uart_tx
    port map (
      i_clock => GClock,
      i_resetBar => GReset,
      i_tick1 => s_tick1,
      i_write => s_txWrite,
      i_data => s_txData,
      o_txd => TxD,
      o_tdre => s_tdre
    );

  -- ==== RX + echo: a received byte is sent back when the sender is idle
  s_resetHigh <= not GReset;

  rx : uart_rx
    port map (
      GClock => GClock,
      GReset => s_resetHigh,
      i_rxd => RxD,
      i_tick => s_tick8,
      i_rdRDR => s_echo,
      i_rdSCSR => '0',
      o_rdr => s_rdr,
      o_rdrf => s_rdrf,
      o_oe => open,
      o_fe => open
    );

  s_echo <= s_rdrf and s_tdre and s_msgIdle;
  s_txWrite <= s_write or s_echo;

  txMux : for i in 7 downto 0 generate
    s_txData(i) <= (s_rdr(i) and s_echo) or (s_data(i) and not s_echo);
  end generate;

end architecture structural;
