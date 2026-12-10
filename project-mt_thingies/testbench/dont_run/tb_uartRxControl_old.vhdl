library ieee;
use ieee.std_logic_1164.all;
use work.tb_lib.all;

entity tb_uartRxControl is
generic ( bit_width : integer :=  8);
end entity;

architecture testbench of tb_uartRxControl is
  component project_uartRx_control is
    port (
    i_baud8, i_resetBar : in std_logic;
    -- i_count : in std_logic_vector(6 downto 0);
    -- o_enableCounter : out std_logic;
    -- o_resetBarCounter : out std_logic;
    i_RxD, i_rdrfRead : in std_logic;
    o_state : out std_logic;
    o_rsrShift, o_rdrLoad, o_feSet, o_oeSet : out std_logic
    );
  end component;

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 10 ns;

  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';

  signal rdrf_tb : std_logic := '0';
  signal data_tb : std_logic := '1';


begin
  dut: project_uartRx_control
   port map(
      i_baud8 => clock_tb,
      i_resetBar => resetLow_tb,
      i_RxD => data_tb,
      i_rdrfRead => rdrf_tb
  );

  clock_process:
  process begin
    while (not sim_end) loop
      clock_tb <= '1';
      wait for clock_period / 2;
      clock_tb <= '0';
      wait for clock_period / 2;
    end loop;
    wait;
  end process clock_process;

  stimulus: 
  process begin
    resetLow_tb <= '0';   
    wait for clock_period / 2;
    resetLow_tb <= '1';   
    wait for clock_period / 4;
    wait for clock_period / 2;


    wait for clock_period * 4;
    send_stream( "11001100", CLOCK_PERIOD * 8, data_tb);

    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;
    wait for clock_period * 8;
    sim_end <= true;
    wait;
  end process stimulus;


end architecture;


