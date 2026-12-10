library ieee;
use ieee.std_logic_1164.all;

entity project_uartTx_control is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick1 : in std_logic;
    i_tdre, i_c : in std_logic;
    o_loadTSR : out std_logic;
    o_shift : out std_logic;
    o_setTDRE : out std_logic;
    o_cntEn : out std_logic;
    o_cntClr : out std_logic;
    o_send : out std_logic
  );
end entity;

architecture structural of project_uartTx_control is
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
  y0n <= (not y1) and (not y0) and (not i_tdre);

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
      o_q => y0,
      o_qBar => open
    );

  o_loadTSR <= y0 and i_tick1;
  o_setTDRE <= y0 and i_tick1;
  o_shift <= y1 and i_tick1;
  o_cntEn <= y1 and i_tick1;
  o_cntClr <= not y1;
  o_send <= y1;
end architecture;
