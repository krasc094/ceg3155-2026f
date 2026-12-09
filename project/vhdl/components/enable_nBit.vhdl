library ieee;
use ieee.std_logic_1164.all;
entity enable_nBit is
  generic (bit_width : integer := 8);
  port (
    i_d : in std_logic_vector(bit_width-1 downto 0);
    i_enable : in std_logic;
    o_d : out std_logic_vector(bit_width-1 downto 0)
);
end entity;

architecture rtl of enable_nBit is begin
  en: for i in i_d'range generate
    o_d(i) <= i_d(i) and i_enable;
  end generate;

end architecture;
