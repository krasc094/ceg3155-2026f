
library ieee;
use ieee.std_logic_1164.all;
entity decoder8_nBit is
  generic (bit_width : integer := 8);
  port (
    sel : in std_logic_vector(2 downto 0);
    i_d : in std_logic_vector(bit_width-1 downto 0);
    o_1, o_2, o_3, o_4, 
    o_5, o_6, o_7, o_8 : out std_logic_vector(bit_width-1 downto 0)
  );
end decoder8_nBit;

architecture rtl of decoder8_nBit is
  component enable_nBit is
    generic (bit_width : integer := 8);
    port (
      i_d : in std_logic_vector(bit_width-1 downto 0);
      i_enable : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

component decoder8_1bit is
  port (
    sel : in std_logic_vector(2 downto 0);
    o_1, o_2, o_3, o_4, 
    o_5, o_6, o_7, o_8 : out std_logic
  );
end component;
  signal int_en : std_logic_vector(8 downto 1);

  signal int_o1, int_o2, int_o3, int_o4,
  int_o5, int_o6, int_o7, int_o8 : std_logic_vector(bit_width-1 downto 0);
begin 
  dec: decoder8_1bit
    port map(
       sel => sel,
       o_1 => int_en(1),
       o_2 => int_en(2),
       o_3 => int_en(3),
       o_4 => int_en(4),
       o_5 => int_en(5),
       o_6 => int_en(6),
       o_7 => int_en(7),
       o_8 => int_en(8)
   ); 
  
  en1: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(1), o_1);
  en2: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(2), o_2);
  en3: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(3), o_3);
  en4: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(4), o_4);
  en5: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(5), o_5);
  en6: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(6), o_6);
  en7: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(7), o_7);
  en8: enable_nBit
    generic map( bit_width => bit_width)
    port map(i_d, int_en(8), o_8);

end architecture;
