-- ==== SHIFT REGISTER TEST BENCH
library ieee;
use ieee.std_logic_1164.all;
entity tb_registerParallel is
  generic ( bit_width : integer := 8 );
  end tb_registerParallel;

architecture testbench of tb_registerParallel is 
  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';

  signal d_tb, o_tb : std_logic_vector(bit_width-1 downto 0) := (others => '0');
  signal load_tb : std_logic := '0';

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;

  component register_nBit is
    generic ( bit_width : integer := 32 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_load : in std_logic;

      i_d : in std_logic_vector(bit_width-1 downto 0);
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

begin
  dut: register_nBit
  generic map ( bit_width => bit_width )
  port map (
    i_clock => clock_tb,
    i_resetLow => resetLow_tb,
    i_load => load_tb,
    
    i_d => d_tb,
    o_d => o_tb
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
    wait for clock_period / 2;

    d_tb <= "00000001"; load_TB <= '1';
    wait for clock_period / 2; -- clock rising edge
    wait for clock_period / 2; -- falling 
    assert o_tb = "00000001" report "test 1: load failed";
    d_tb <= "00000000"; load_TB <= '0';

    wait for clock_period / 2;
    sim_end <= true;
    wait;
  end process stimulus;
end testbench;
