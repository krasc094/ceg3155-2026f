library ieee;
use ieee.std_logic_1164.all;

-- Idle = 00, Wait = 01, Write = 10
entity uart_msg_fsm is
  port (
    i_clock, i_resetBar : in std_logic;
    i_change, i_tdre, i_last : in std_logic;
    o_loadPrev, o_clrIdx, o_incIdx, o_write : out std_logic
  );
end entity;

architecture structural of uart_msg_fsm is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal y1, y0, y1n, y0n, idle : std_logic;
begin
  idle <= (not y1) and (not y0);

  y1n <= y0 and i_tdre;
  y0n <= (idle and i_change) or (y0 and not i_tdre) or (y1 and not i_last);

  ff_y1 : enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => y1n, i_enable => '1',
              i_clock => i_clock, o_q => y1, o_qBar => open);
  ff_y0 : enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => y0n, i_enable => '1',
              i_clock => i_clock, o_q => y0, o_qBar => open);

  o_loadPrev <= idle and i_change;
  o_clrIdx <= idle;
  o_incIdx <= y1;
  o_write <= y1;
end architecture;
