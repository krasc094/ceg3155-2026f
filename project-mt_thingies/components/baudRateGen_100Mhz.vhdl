library ieee;
use ieee.std_logic_1164.all;

entity baudRate100Mhz is
  port(
    i_clk_100Mhz : in std_logic;
    i_resetBar : in std_logic;
    i_sel : in std_logic_vector(2 downto 0);
    o_tick1 : out std_logic;
    o_tick8 : out std_logic
  );
end baudRate100Mhz;

architecture structural of baudRate100Mhz is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component mux8_nBit is
    generic (bit_width : integer := 8);
    port (
      i_1, i_2, i_3, i_4,
      i_5, i_6, i_7, i_8 : in std_logic_vector(bit_width-1 downto 0);
      sel : in std_logic_vector(2 downto 0);
      o : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component counterN_clr is
    generic ( bit_width : integer := 15 );
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_clear : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component comparator_nBit is
    generic (bit_width : integer := 4);
    port (
      i_a, i_b : in std_logic_vector(bit_width-1 downto 0);
      o_gt : out std_logic;
      o_lt : out std_logic;
      o_gteq : out std_logic
    );
  end component;

  -- period - 1, where period = 2 x divisor of table 2
  signal int_periodM1 : std_logic_vector(15 downto 0);
  signal int_count8 : std_logic_vector(15 downto 0);
  signal int_count : std_logic_vector(2 downto 0);
  signal int_atTop : std_logic;
  signal int_tick8 : std_logic;
begin
  m : mux8_nBit
    generic map( bit_width => 16 )
    port map(
      i_1 => "0000000101000101",  -- 325
      i_2 => "0000001010001001",  -- 649
      i_3 => "0000010100010101",  -- 1301
      i_4 => "0000101000101011",  -- 2603
      i_5 => "0001010001010111",  -- 5207
      i_6 => "0010100010101111",  -- 10415
      i_7 => "0101000101100001",  -- 20833
      i_8 => "1010001011000001",  -- 41665
      sel => i_sel,
      o => int_periodM1
    );

  comp8 : comparator_nBit
    generic map( bit_width => 16 )
    port map(
      i_a => int_count8,
      i_b => int_periodM1,
      o_gt => open,
      o_lt => open,
      o_gteq => int_atTop
    );

  count8 : counterN_clr
    generic map( bit_width => 16 )
    port map(
      i_clock => i_clk_100Mhz,
      i_resetBar => i_resetBar,
      i_enable => '1',
      i_clear => int_atTop,
      o_count => int_count8
    );

  tickFF : enARdFF_2
    port map(
      i_resetBar => i_resetBar,
      i_d => int_atTop,
      i_enable => '1',
      i_clock => i_clk_100Mhz,
      o_q => int_tick8,
      o_qBar => open
    );

  count : counterN_clr
    generic map( bit_width => 3 )
    port map(
      i_clock => i_clk_100Mhz,
      i_resetBar => i_resetBar,
      i_enable => int_tick8,
      i_clear => '0',
      o_count => int_count
    );

  o_tick8 <= int_tick8;
  o_tick1 <= int_tick8 and int_count(2) and int_count(1) and int_count(0);
end architecture;
