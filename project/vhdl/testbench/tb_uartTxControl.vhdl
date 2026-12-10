library ieee;
use ieee.std_logic_1164.all;
use work.tb_lib.all;

entity tb_uartTxControl is
end entity;


architecture testbench of tb_uartTxControl is
  component project_uartTx_control is
    port (
    i_baud, i_resetBar : in std_logic;
    i_tdreRead : in std_logic;
    i_tdrLoad: in std_logic;
    

    o_tsrLoad, o_tsrShift, 
    o_tdreSet, o_isSending : out std_logic
    ) ;
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  signal sim_end : BOOLEAN := false;

  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';

  signal tdreIn_tb : std_logic := '1';
  signal tdreOut_tb : std_logic := '0';
  signal loadTSR_tb, shiftTSR_tb: std_logic := '0';
begin

  clock_process: process begin
    clock_procedure ( clock_tb, sim_end, CLOCK_PERIOD );
  end process;

  dut: project_uartTx_control
    port map(
      i_baud => clock_tb,
      i_resetBar => resetLow_tb,
      i_tdrLoad => '0',
      i_tdreRead => tdreIn_tb,
      o_tsrLoad => loadTSR_tb,
      o_tsrShift => shiftTSR_tb,
      o_tdreSet => tdreOut_tb 
    );

  stimulus: 
  process begin
    resetLow_tb <= '0';   
    wait for clock_period / 2;
    resetLow_tb <= '1';   
    wait for clock_period / 4; 

    tdreIn_tb <= '0';

    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;


    sim_end <= true;
    wait;
  end process stimulus;
end architecture;
