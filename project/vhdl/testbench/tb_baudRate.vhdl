library ieee;
use ieee.std_logic_1164.all;
entity tb_baudRate is
end tb_baudRate;

architecture testbench of tb_baudRate is
  signal tb_clock : std_logic := '0';
  signal tb_sel : std_logic_vector(2 downto 0) := "000";
  signal tb_resetBar : std_logic := '0';
  signal tb_baud8 : std_logic := '0';
  signal tb_baud : std_logic := '0';

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;

  component baudRate100Mhz is
    port(
      i_clk_100Mhz : in std_logic;
      i_sel : in std_logic_vector(2 downto 0);
      
      o_BClk : out std_logic;
      o_BClkx8 : out std_logic
    );
  end component;

begin
  clock_process:
  process begin
    while (not sim_end) loop
      tb_clock <= '1';
      wait for CLOCK_PERIOD / 2;
      tb_clock <= '0';
      wait for CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process clock_process;

  dut: baudRate100Mhz
    port map(
      i_clk_100Mhz => tb_clock,
      i_sel => tb_sel,
      o_BClk => tb_baud,
      o_BClkx8 => tb_baud8
    );

  stimulus: 
  process begin
    wait for CLOCK_PERIOD / 2;
    tb_sel <= "000";
    wait for 
    (CLOCK_PERIOD * 163) * ((
      8 -- amount of baud8 cycles
      * 8 -- amount of baud cycles
      * 4 -- compensate for both edges of baud8 and baud cycles
      ))
      ;  

    sim_end <= true;
    wait;
  end process stimulus;
end architecture;
