library ieee;
use ieee.std_logic_1164.all;

entity counterN_clr is
  generic ( bit_width : integer := 15 );
  port (
    i_clock, i_resetBar : in std_logic;
    i_enable, i_clear : in std_logic;
    o_count : out std_logic_vector(bit_width-1 downto 0)
  );
end entity;

architecture structural of counterN_clr is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal q, sum, nxt, carry : std_logic_vector(bit_width-1 downto 0);
  signal ffEnable : std_logic;
begin
  ffEnable <= i_enable or i_clear;

  sum(0) <= not q(0);
  carry(0) <= q(0);

  inc: for i in 1 to bit_width-1 generate
    sum(i) <= q(i) xor carry(i-1);
    carry(i) <= q(i) and carry(i-1);
  end generate;

  bits: for i in bit_width-1 downto 0 generate
    nxt(i) <= sum(i) and not i_clear;

    ff_i: enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => nxt(i),
        i_enable => ffEnable,
        i_clock => i_clock,
        o_q => q(i),
        o_qBar => open
      );
  end generate;

  o_count <= q;
end architecture;
