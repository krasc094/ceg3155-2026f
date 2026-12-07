library ieee;
use ieee.std_logic_1164.all;

entity allZeroes_8 is
  port (
    i_a : in std_logic_vector(7 downto 0);
    o_q : out std_logic
  );
end allZeroes_8;

architecture structural of allZeroes_8 is
  signal int_proxy1, int_proxy2, int_proxy3, int_proxy4 : std_logic := '0';
begin
  int_proxy1 <= not i_a(0) and not i_a(1);
  int_proxy2 <= not i_a(2) and not i_a(3);
  int_proxy3 <= not i_a(4) and not i_a(5);
  int_proxy4 <= not i_a(6) and not i_a(7); 

  o_q <= int_proxy1 and int_proxy2 and int_proxy3 and int_proxy4;
end architecture;
