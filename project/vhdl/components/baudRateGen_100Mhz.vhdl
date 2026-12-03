library ieee;
use ieee.std_logic_1164.all;

entity baudRate100Mhz is
  port(
    i_clk_100Mhz : in std_logic;
    i_sel : in std_logic_vector(2 downto 0);
    
    o_BClk : out std_logic;
    o_BClkx8 : out std_logic
  );
end baudRate100Mhz;

architecture structural of baudRate100Mhz is
  component tFF is
    port(
      i_t		: in	std_logic;
      i_clock		: in	std_logic;
      o_q, o_qbar	: out	std_logic);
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

  component binaryCounter_nbit is
  generic ( bit_width : integer := 16 );
    port(
      i_clock : in std_logic; 
      i_enable : in std_logic;
      i_resetLow : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component comparator_nBit is
    generic (bit_width : integer := 4);
    port (
      i_a, i_b : in  std_logic_vector(bit_width-1 downto 0);
      o_gt     : out std_logic;
      o_lt     : out std_logic;   
      o_gteq   : out std_logic    
    );
  end component;

  signal int_divisor : std_logic_vector(14 downto 0);
  
  signal int_count8 : std_logic_vector(14 downto 0);
  signal int_count : std_logic_vector(3 downto 0);
  signal int_resetCount8 : std_logic := '0';
  signal int_bClk8, int_bClk : std_logic := '0';
begin
  m : mux8_nBit
    generic map( bit_width => 15 )
    port map(
      i_1 => "000000010100011",
      i_2 => "000000101000101",
      i_3 => "000001010001011",
      i_4 => "000010100010110",
      i_5 => "000101000101100",
      i_6 => "001010001011000",
      i_7 => "010100010110001",
      i_8 => "101000101100001",
      sel => i_sel,
      o => int_divisor
  );

  count8 : binaryCounter_nbit
    generic map( bit_width => 15 )
    port map(
      i_clock => i_clk_100Mhz,
      i_enable => '1',
      i_resetLow => int_resetCount8,
      o_count => int_count8
    );

  comp8 : comparator_nbit
    generic map( bit_width => 15 )
    port map(
      i_a => int_count8,
      i_b => int_divisor,
      o_gteq => int_resetCount8
  );

  bclk : tFF
    port map(
      i_t => int_resetCount8,
      i_clock => i_clk_100Mhz,
      o_q => int_bClk8
  );

  count : binaryCounter_nbit
    generic map( bit_width => 4 )
    port map(
      i_clock => int_bClk8,
      i_enable => '1',
      i_resetLow => '0',
      o_count => int_count
    );
  
  o_BClkx8 <= int_bClk8;
  o_BClk <= int_count(3);

end architecture;
