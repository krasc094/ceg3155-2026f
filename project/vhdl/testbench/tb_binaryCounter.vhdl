library ieee;
use ieee.std_logic_1164.all;
entity tb_binaryCounter is 
  generic ( bit_width : integer := 16 ) ;
end tb_binaryCounter;

architecture testbench of tb_binaryCounter is 
  signal clock_tb : std_logic := '0';
  signal resetLow_tb: std_logic := '1';
  signal enable_tb: std_logic := '0';

  signal count_tb : std_logic_vector(bit_width-1 downto 0) := (others => '0');

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 10 ns;

  component binaryCounter_nbit is
  generic ( bit_width : integer := 16 ) ;
    port(
      i_clock : in std_logic; 
      i_resetLow : in std_logic;
      i_enable : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

begin
  dut: binaryCounter_nbit
  generic map (bit_width => bit_width)
  port map (
    i_clock => clock_tb,
    i_resetLow => resetLow_tb,
    i_enable => enable_tb,
    o_count => count_tb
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

      enable_tb <= '1';
      wait for clock_period * 16;


      wait for clock_period / 2;
      enable_tb <= '0';
      assert count_tb = "0000000000010000" report "test 1: count to 16 failed";

      sim_end <= true;
      resetLow_tb <= '0';
    end process stimulus;
end testbench;
