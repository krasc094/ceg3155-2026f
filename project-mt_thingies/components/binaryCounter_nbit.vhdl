-- == PARAMETRIC BINARY COUNTER
-- asynchronous reset
-- deps: tFF
library ieee;
use ieee.std_logic_1164.all;
entity binaryCounter_nBit is
generic ( bit_width : integer := 16 ) ;
  port(
    i_clock : in std_logic; 
    i_enable : in std_logic;
    i_resetLow : in std_logic;
    o_count : out std_logic_vector(bit_width-1 downto 0)
  );
end binaryCounter_nBit;

architecture structural of binaryCounter_nBit is
  component tFF IS
    port (
      i_t		: in	std_logic;
      i_clock		: in	std_logic;
      o_q, o_qBar	: out	std_logic);
  end component;

  signal int_count : std_logic_vector(bit_width-1 downto 0) := (others => '0');
  signal int_t : std_logic_vector(bit_width-1 downto 0) := (others => '0');
begin

  int_t(0) <= i_enable;-- or (i_reset and int_count(0));

  t_i: for i in bit_width-1 downto 1 generate
  begin
    int_t(i) <= 
    (int_count(i-1) and int_t(i-1) and i_resetLow and i_enable) 
    or (int_count(i) and not i_resetLow);
  end generate;

  bits: for i in bit_width-1 downto 0 generate
  begin
    o_count(i) <= int_count(i) and i_resetLow;
    bit: tFF
    port map (
      i_clock => i_clock,
      i_t => int_t(i),
      o_q => int_count(i)
    );
  end generate;
end architecture;
