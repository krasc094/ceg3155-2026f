library ieee;
use ieee.std_logic_1164.all;
use work.tb_lib.all;

entity tb_uartRx is
generic ( bit_width : integer :=  8);
end entity;

architecture testbench of tb_uartRx is
  component project_uartRx is
    port (
      i_baud8, i_resetBar : in std_logic;
      i_RxD : in std_logic;
      i_scsrData : in std_logic_vector(7 downto 0);

      o_rdrData : out std_logic_vector(7 downto 0);
      o_rdrfSet, o_oeSet, o_feSet : out std_logic
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  signal sim_end : BOOLEAN := false;

  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';

  signal rdr_tb : std_logic_vector(7 downto 0) := (others => '0');
  signal scsr_tb : std_logic_vector(7 downto 0) := (others => '0');
  signal rxd_tb : std_logic := '1';
    
  signal data_tb : std_logic_vector(7 downto 0) := (others => '0');
  

begin
  dut: project_uartRx
   port map(
      i_baud8 => clock_tb,
      i_resetBar => resetLow_tb,
      i_RxD => rxd_tb,
      i_scsrData => scsr_tb,
      o_rdrData => rdr_tb
  );

  clock_process: process begin
    clock_procedure ( clock_tb, sim_end, CLOCK_PERIOD );
  end process;

  stimulus: 
  process begin
    resetLow_tb <= '0';   
    wait for clock_period / 2;
    resetLow_tb <= '1';   
    wait for clock_period / 4;

    -- should receive byte 1011 0011
    -- 0/1100110/1/1
    send_stream("0110011011", clock_period * 8, rxd_tb);
    wait for clock_period * 8;
    assert rdr_tb = "10110011" report "test 1 failed: RDR should be 10110011";

    send_stream("0000000001", clock_period * 8, rxd_tb);
    wait for clock_period * 8;
    assert rdr_tb = "00000000" report "test 2 failed: RDR should be 00000000";


    sim_end <= true;
    wait;
  end process stimulus;


end architecture;


