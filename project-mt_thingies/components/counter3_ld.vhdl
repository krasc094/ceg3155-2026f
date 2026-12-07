-- ==== 3-BIT UP COUNTER WITH SYNCHRONOUS LOAD (ct1)
-- wraps 7 -> 0 by itself
library ieee;
use ieee.std_logic_1164.all;

entity counter3_ld is
  port (
    i_clock, i_resetBar : in std_logic;
    i_enable, i_load : in std_logic;
    i_d : in std_logic_vector(2 downto 0);
    o_count : out std_logic_vector(2 downto 0)
  );
end entity;

architecture structural of counter3_ld is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal q, inc, nxt : std_logic_vector(2 downto 0);
begin
  inc(0) <= not q(0);
  inc(1) <= q(1) xor q(0);
  inc(2) <= q(2) xor (q(1) and q(0));

  bits: for i in 2 downto 0 generate
    nxt(i) <= (i_load and i_d(i)) or (not i_load and inc(i));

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
