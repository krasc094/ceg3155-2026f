library ieee;
use ieee.std_logic_1164.all;

entity uartTx_fsm is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick1 : in std_logic;
    i_TDRE, i_c : in std_logic;

    o_loadTSR : out std_logic;
    o_setTDRE : out std_logic;
    o_shift : out std_logic;
    o_counterEnable : out std_logic;
    o_counterClear : out std_logic;
    o_isSending : out std_logic
  );
end entity;

architecture structural of uartTx_fsm is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal y1, y0, y1n, y0n : std_logic;
begin
  y1n <= y0 or (y1 and not i_c);
  y0n <= (not y1) and (not y0) and (not i_TDRE);

  ff_y1 : enARdFF_2
    port map (
      i_resetBar => i_resetBar,
      i_d => y1n,
      i_enable => i_tick1,
      i_clock => i_clock,
      o_q => y1,
      o_qBar => open
    );

  ff_y0 : enARdFF_2
    port map (
      i_resetBar => i_resetBar,
      i_d => y0n,
      i_enable => i_tick1,
      i_clock => i_clock,
      o_q => y0
    );

  o_loadTSR <= y0 and i_tick1;
  o_setTDRE <= y0 and i_tick1;
  o_shift <= y1 and i_tick1;
  o_counterEnable <= y1 and i_tick1;
  o_counterClear <= not y1;
  o_isSending <= y1;

end architecture;
