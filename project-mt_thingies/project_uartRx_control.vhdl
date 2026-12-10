
library ieee;
use ieee.std_logic_1164.all;

entity project_uartRx_control is
  port (
    i_clock, i_resetBar, i_tick : in std_logic;
    i_R, i_S, i_Z, i_stop, i_F : in std_logic;

    o_state : out std_logic;
    o_ldCt1, o_clrCt2, o_incCt2 : out std_logic;
    o_shift, o_loadRDR, o_setFE, o_setOE : out std_logic
  );
end entity;

architecture structural of project_uartRx_control is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal int_y0, int_exitBar, int_y0Next : std_logic;
begin

  int_exitBar <= not(i_S and(i_stop or (i_Z and i_R)));

  int_y0Next <= int_exitBar and (not(i_R) or int_y0);


  state: enARdFF_2
    port map (
      i_resetBar => i_resetBar,
      i_d => int_y0Next,
      i_enable => i_tick,
      i_clock => i_clock,
      o_q => int_y0
    );

  o_state   <= int_y0;
  o_ldCt1   <= not int_y0;
  o_clrCt2  <= not int_y0;
  o_incCt2  <= int_y0 and i_S;
  o_shift   <= int_y0 and i_S and not i_stop;
  o_loadRDR <= int_y0 and i_S and i_stop and i_R and not i_F;
  o_setFE   <= int_y0 and i_S and i_stop and not i_R and not i_F;
  o_setOE   <= int_y0 and i_S and i_stop and i_F;

end architecture;
