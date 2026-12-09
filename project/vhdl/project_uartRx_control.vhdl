library ieee;
use ieee.std_logic_1164.all;

entity project_uartRx_control is
  port (
    i_baud8, i_resetBar : in std_logic;
    -- i_count : in std_logic_vector(6 downto 0);
    -- o_enableCounter : out std_logic;
    -- o_resetBarCounter : out std_logic;
    i_RxD, i_rdrfRead : in std_logic;
    o_state : out std_logic;
    o_rsrShift, o_rdrLoad, o_feSet, o_oeSet : out std_logic
  );
end entity;

architecture structural of project_uartRx_control is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component binaryCounter_nBit is
    generic ( bit_width : integer := 16 ) ;
      port(
        i_clock : in std_logic; 
        i_enable : in std_logic;
        i_resetlow : in std_logic;
        o_count : out std_logic_vector(bit_width-1 downto 0)
      );
  end component;

  component comparator_nBit is
    generic ( bit_width : integer := 4 );
    port (
      i_a, i_b : in std_logic_vector(bit_width-1 downto 0);
      o_gt, o_lt, o_gteq : out std_logic
    );
  end component;
  -- signal int_y0, int_exitBar, int_y0Next : std_logic;
  signal int_state, int_stateNext: std_logic_vector(1 downto 0) := "01";

  alias s1 is int_state(1);
  alias s0 is int_state(0);
  
  signal int_enCounter : std_logic := '0';
  signal int_resetBarCounter : std_logic := '1';
  signal int_count : std_logic_vector(6 downto 0) := (others => '0');

  signal int_countMod4IsZero : std_logic := '0';
  signal int_countIsNotZero : std_logic := '0';
  signal int_doneReceiving : std_logic := '0';
  signal int_clockIsOffset : std_logic := '0';

  signal int_parityFlip, int_parityq : std_logic := '0';
  signal int_parityqBar : std_logic := '1';

  signal int_exit : std_Logic := '0';
begin

  -- for i in 1 downto 0 generate begin end generate

  clockOffset: binaryCounter_nBit
    generic map( bit_width => 7 )
      port map(
      i_clock => i_baud8,
      i_enable => int_enCounter,
      i_resetLow => int_resetBarCounter,
      o_count => int_count
  );

  isOffset: comparator_nBit
    generic map (bit_width => 7)
    port map (
      i_a => int_count,
      i_b => "0000101",
      o_gteq => int_clockIsOffset
    );

  isCounting: comparator_nBit
    generic map (bit_width => 7)
    port map (
      i_a => int_count,
      i_b => "0000001",
      o_gteq => int_countIsNotZero
    );

  -- happens every 8 clock cycles starting from 4
  int_countMod4IsZero <= int_count(2) and not int_count(1) and not int_count(0);

  -- (8 baud8 cycles * 8 bits) + 4 offset
  countIs68: comparator_nBit
    generic map (bit_width => 7)
    port map (
      i_a => int_count,
      i_b => "1000101",
      o_gteq => int_doneReceiving
    );

  parity: enARdFF_2
    port map(
      i_resetBar => int_resetBarCounter,
      i_d => int_parityqBar,
      i_enable => int_parityFlip,
      i_clock => i_baud8,
      o_q => int_parityq,
      o_qBar => int_parityqBar
  );

  -- R is rxd
  -- s is count > 4
  -- z is count mod 4
  -- stop is done receiving
  -- f is rdrf
  
  int_parityFlip <= int_countMod4IsZero and i_RxD;
  o_rdrLoad <= s1 and int_doneReceiving;
  o_rsrShift <= s1 and int_countMod4IsZero and int_clockIsOffset and not int_doneReceiving;

  int_enCounter <= int_stateNext(1) or (not i_RxD and s0); 
  int_resetBarCounter <= (i_resetBar and s1);

  int_stateNext(1) <= (s0 and not i_RxD) or (s1 and not int_doneReceiving);
  int_stateNext(0) <= (s0 and i_RxD) or (not s0 and not int_countIsNotZero) or (s1 and int_doneReceiving);
 
  state: for i in 1 downto 0 generate begin
    state_i: enARdFF_2
      port map(
      i_clock => i_baud8,
      i_resetBar => i_resetBar,
      i_d => int_stateNext(i),
      o_q => int_state(i),
      i_enable => '1'
    );
  end generate;

  o_feSet <= s1 and int_countIsNotZero and not i_RxD and not i_rdrfRead;
  o_oeSet <= s1 and int_countIsNotZero and i_rdrfRead ;
end architecture;
