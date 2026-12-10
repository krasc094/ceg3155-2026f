library ieee;
use ieee.std_logic_1164.all;
entity decoder8_1bit is
  port (
    sel : in std_logic_vector(2 downto 0);
    o_1, o_2, o_3, o_4, 
    o_5, o_6, o_7, o_8 : out std_logic
  );
end decoder8_1Bit;

architecture rtl of decoder8_1Bit is
begin
  o_1 <= not sel(2) and not sel(1) and not sel(0);
  o_2 <= not sel(2) and not sel(1) and sel(0);
  o_3 <= not sel(2) and sel(1) and not sel(0);
  o_4 <= not sel(2) and sel(1) and sel(0);
  o_5 <= sel(2) and not sel(1) and not sel(0);
  o_6 <= sel(2) and not sel(1) and sel(0);
  o_7 <= sel(2) and sel(1) and not sel(0);
  o_8 <= sel(2) and sel(1) and sel(0);
end architecture;
