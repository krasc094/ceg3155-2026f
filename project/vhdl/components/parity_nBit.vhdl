library ieee;
use ieee.std_logic_1164.all;
entity parity_nBit is
  generic ( bit_width : integer := 16 ) ;
  port(
    i_d : in std_logic_vector(bit_width-1 downto 0);
    i_useEvenParity : in std_logic;
    o_parity : out std_logic
  );
end parity_nBit;

architecture structural of parity_nBit is
  signal int_d : std_logic_vector(bit_width-1 downto 0) := (others => '0');
begin

  o_parity <= i_useEvenParity xor int_d(0);
  p_i: for i in bit_width-1 downto 1 generate
    int_d(i-1) <= i_d(i) xor int_d(i);
  end generate;

end architecture;
