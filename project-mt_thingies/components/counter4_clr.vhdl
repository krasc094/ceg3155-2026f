-- ==== 4-BIT UP COUNTER WITH SYNCHRONOUS CLEAR (ct2)
-- same as Lab 4 counter4, plus i_clear
library ieee;
use ieee.std_logic_1164.all;

entity counter4_clr is
  port (
    i_clock, i_resetBar : in std_logic;
    i_enable, i_clear : in std_logic;
    o_count : out std_logic_vector(3 downto 0)
  );
end entity;

architecture structural of counter4_clr is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component adder4 is
    port (
      i_a, i_b : in std_logic_vector(3 downto 0);
      i_cin : in std_logic;
      o_sum : out std_logic_vector(3 downto 0);
      o_cout : out std_logic
    );
  end component;

  signal q, sum, nxt : std_logic_vector(3 downto 0);
begin
  add: adder4
    port map (i_a => q, i_b => "0000", i_cin => '1', o_sum => sum, o_cout => open);

  bits: for i in 3 downto 0 generate
    nxt(i) <= sum(i) and not i_clear;

    ff_i: enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => nxt(i),
        i_enable => i_enable,
        i_clock => i_clock,
        o_q => q(i)
      );
  end generate;

  o_count <= q;
end architecture;
