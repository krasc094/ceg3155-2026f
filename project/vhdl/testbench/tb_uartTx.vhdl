library ieee;
use ieee.std_logic_1164.all;
use work.tb_lib.all;

entity tb_uartTx is
end entity;

architecture testbench of tb_uartTx is
  constant CLOCK_PERIOD : time := 10 ns;
  signal sim_end : BOOLEAN := false;

  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';
  
  signal tdreIn_tb, tdreOut_tb : std_logic := '0';
  signal tdrDataIn_tb : std_logic_vector(7 downto 0) := (others => '0');
  signal tdrLoad_tb : std_logic := '0';

  signal d_tb : std_logic;

  signal shouldBe_tb : std_logic := '0';

  component project_uartTx is
    port(
      i_baud, i_resetBar : in std_logic;
      i_tdreRead : std_logic;
      i_tdrDataIn : in std_logic_vector(7 downto 0);
      i_tdrLoad : in std_logic;
      o_TxD : out std_logic;
      o_tdreSet : out std_logic
    );
  end component;

  component enardFF_2 is
      port (
          i_resetBar : in  std_logic;
          i_d        : in  std_logic;
          i_enable   : in  std_logic;
          i_clock    : in  std_logic;
          o_q        : out std_logic;
          o_qbar     : out std_logic
      );
  end component;

  signal int_resetTdre, resetTdre_tb: std_logic;
begin
  clock_process: process begin
    clock_procedure ( clock_tb, sim_end, CLOCK_PERIOD );
  end process;

  dut: project_uartTx
    port map(
      i_baud => clock_tb,
      i_resetBar => resetLow_tb,
      i_tdreRead => tdreOut_tb,
      i_tdrDataIn => tdrDataIn_tb,
      i_tdrLoad => tdrLoad_tb,
      o_tdreSet => tdreIn_tb,
      o_TxD => d_tb
  );

  tdre: enARdFF_2
      port map(
      i_resetBar => int_resetTdre,
      i_d => tdreIn_tb,
      i_enable => '1',
      i_clock => clock_tb,
      o_q => tdreOut_tb
  );

  int_resetTdre <= resetLow_tb and not resetTdre_tb;

  stimulus: 
  process begin
    resetLow_tb <= '0';   
    shouldBe_tb <= '1';
    wait for clock_period / 2;
    resetLow_tb <= '1';   

    wait for clock_period;

    --transmits right to left
    resetTdre_tb <= '1';
    tdrDataIn_tb <= "10101010"; tdrLoad_tb <= '1';
    shouldBe_tb <= '0';

    wait for clock_period;
    shouldBe_tb <= '1'; resetTdre_tb <= '0'; tdrLoad_tb <= '0'; 

    check_stream("10101010", d_tb, clock_period, shouldBe_tb);
    wait for clock_period;

    resetTdre_tb <= '1';
    tdrDataIn_tb <= "10011001"; tdrLoad_tb <= '1';

    wait for clock_period;
    shouldBe_tb <= '0'; resetTdre_tb <= '0'; tdrLoad_tb <= '0';

    wait for clock_period;
    check_stream("10011001", d_tb, clock_period, shouldBe_tb);

    wait for clock_period;


    wait for clock_period;
    sim_end <= true;
    wait;
  end process stimulus;
end architecture;
