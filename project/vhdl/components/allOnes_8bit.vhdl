library ieee;
use ieee.std_logic_1164.all;

entity allOnes_8 is
  port (
    i_a : in std_logic_vector(7 downto 0);
    o_q : out std_logic
  );
end allOnes_8;

architecture structural of allOnes_8 is
  signal int_proxy1, int_proxy2 : std_logic := '0';
begin
  int_proxy1 <= i_a(0) and i_a(1) and i_a(2) and i_a(3);
  int_proxy2 <= i_a(4) and i_a(5) and i_a(6) and i_a(7); 
  o_q <= int_proxy1 and int_proxy2;

end architecture;
