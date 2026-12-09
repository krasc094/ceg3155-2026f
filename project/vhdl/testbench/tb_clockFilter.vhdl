-- ==== CLOCK FILTER TEST BENCH
-- verified 2026/12/02
library ieee;
use ieee.std_logic_1164.all;
entity tb_clockFilter is
end tb_clockFilter;

architecture testbench of tb_clockFilter is 
  signal tb_clock : std_logic := '0';
  signal tb_kbClock : std_logic := '0';
  signal tb_resetLow : std_logic := '1';
  signal tb_filteredClock : std_logic := '0';

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;
  constant KB_CLOCK_PERIOD : time := 10000 ns;

component clockFilter_100Mhz is
    port (
        i_clk_100mhz : in std_logic;   -- 100 MHz global clock
        i_kbClk : in  std_logic;   -- raw keyboard clock (HC)
        i_resetLow : in std_logic;   -- global reset, active low
        o_clkFiltered : out std_logic    -- filtered clock
    );
end component;
begin
  dut: clockFilter_100Mhz
  port map (
      i_clk_100mhz => tb_clock,
      i_kbClk => tb_kbClock,
      i_resetLow => tb_resetLow,
      o_clkFiltered => tb_filteredClock
  );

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
  
  kb_clock_process:
  process begin
    while (not sim_end) loop
      tb_kbClock <= '1';
      wait for KB_CLOCK_PERIOD / 2;
      tb_kbClock <= '0';
      wait for KB_CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process kb_clock_process;

  stimulus: 
  process begin
    wait for KB_CLOCK_PERIOD * 8;

    sim_end <= true;
    wait;
  end process stimulus;
end testbench;
