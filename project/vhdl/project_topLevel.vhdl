library ieee;
use ieee.std_logic_1164.all;
entity project_topLevel is
  port(
    GClock : in std_logic;
    GReset : in std_logic;
    KbClock : in std_logic;
    KbInfo : in std_logic;
   
    SSCS : in std_logic;
    SW1 : in std_logic_vector(3 downto 0);
    SW2 : in std_logic_vector(3 downto 0);
    RxD : in std_logic;

    TxD : out std_logic;
    MSTL: out std_logic_vector(2 downto 0);
    SSTL: out std_logic_vector(2 downto 0);
    BCD1: out std_logic_vector(3 downto 0);
    BCD2: out std_logic_vector(3 downto 0)
  );
end project_topLevel;

architecture structural of project_topLevel is

  component shiftRegisterSerial is
    generic ( bit_width : integer := 4);
    port (
      i_clock, i_resetLow : in std_logic;
      i_shift : in std_logic;
      i_d : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component lab3_trafficLightController is
    port (
      GClock : in  std_logic;
      GReset : in  std_logic;
      SSCS   : in  std_logic;
      MSC    : in  std_logic_vector(3 downto 0);
      SSC    : in  std_logic_vector(3 downto 0);
      MSTL   : out std_logic_vector(2 downto 0);
      SSTL   : out std_logic_vector(2 downto 0);
      BCD1   : out std_logic_vector(3 downto 0);
      BCD2   : out std_logic_vector(3 downto 0);
      o_state : out std_logic_vector(3 downto 0)
    );
  end component;

component lab4_keyboard is
  port (
    GClock : in std_logic; 
    GReset: in std_logic; 
    KbClock: in std_logic; 
    KbInfo: in std_logic; 

    BCD1 : out std_logic_vector(3 downto 0);
    BCD2 : out std_logic_vector(3 downto 0)
  );
end component;

  component project_uart is
  port (
    i_clock, i_resetBar : in std_logic;
    io_Data : inout std_logic_vector (7 downto 0);
    i_select : in std_logic;
    i_address : in std_logic_vector(1 downto 0);
    i_readWrite : in std_logic;

    i_RxD : in std_logic;
    o_TxD, o_IRQ : out std_logic
  );
  end component;

  component project_uart_control is
    port (
      i_clock, i_resetLow : in std_logic;
      i_trafficLightState : in std_logic_vector(3 downto 0);
      i_IRQ : in std_logic;
      io_data : inout std_logic_vector(7 downto 0);
      o_address : out std_logic_vector(1 downto 0);
      o_readWrite : out std_logic;
      o_select : out std_logic
    );
  end component;

  component clockDiv_100mhz is
    port (
      i_clk_100mhz : in	std_logic;
      o_clk_25Mhz : out std_logic;
      o_clk_20hz : out std_logic;
      o_clk_10hz : out std_logic;
      o_clk_5hz : out std_logic
    );
  end component;

  signal int_clock : std_logic := '0';
  signal int_trafficLightState : std_logic_vector(3 downto 0) := (others => '0');
  signal int_scancode : std_logic_vector(7 downto 0) := (others => '0');

  signal int_uartBusData : std_logic_vector(7 downto 0) := (others => '0');
  signal int_uartSelect, int_uartRW : std_logic;
  signal int_uartAddress : std_logic_vector (1 downto 0) := (others => '0');
  signal int_uartIRQ : std_logic;

begin
  clkDiv : clockDiv_100mhz
    port map (
    i_clk_100mhz => GClock,
    o_clk_25Mhz => int_clock
  );

  lab3: lab3_trafficLightController
    port map(
      GClock => int_clock,
      GReset => GReset,
      SSCS => SSCS,
      MSC => SW1,
      SSC => SW2,
      MSTL => MSTL,
      SSTL => SSTL,
      BCD1 => BCD1,
      BCD2 => BCD2,
      o_state => int_trafficLightState
  );

  lab4: lab4_keyboard
    port map(
      GClock => int_clock,
      GReset => GReset,
      KbClock => KbClock,
      KbInfo => KbInfo,
      BCD1 => int_scancode(3 downto 0),
      BCD2 => int_scancode(7 downto 4)
  );

  uart: project_uart
    port map(
      i_clock => int_clock,
      i_resetBar => GReset,
      io_Data => int_uartBusData,
      i_select => int_uartSelect,
      i_address => int_uartAddress,
      i_readWrite => int_uartRW,
      i_RxD => RxD,
      o_TxD => TxD,
      o_IRQ => int_uartIRQ
  );

  uartControl: project_uart_control
    port map(
      i_clock => int_clock,
      i_resetLow => GReset,
      i_trafficLightState => int_trafficLightState,
      i_IRQ => int_uartIRQ,
      io_data => int_uartBusData,
      o_address => int_uartAddress,
      o_readWrite => int_uartRW,
      o_select => int_uartSelect
  );
end architecture structural;
