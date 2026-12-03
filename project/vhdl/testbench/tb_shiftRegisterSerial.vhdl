-- ==== shift+load register test bench
-- verified 2026/12/02 with verilog 08

library ieee;
use ieee.std_logic_1164.all;

entity tb_shiftRegisterSerial is
generic ( bit_width : integer :=  8);
end entity;

architecture testbench of tb_shiftRegisterSerial is

  component shiftRegisterSerial is
    generic ( bit_width : integer := 4);
    port (
      i_clock, i_resetLow : in std_logic;
      i_shift : in std_logic;
      i_d : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;

  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';
  signal shift_tb : std_logic := '0';
  signal d_tb : std_logic := '0';
  signal o_tb : std_logic_vector(bit_width-1 downto 0) := (others => '0');

begin

  dut: shiftRegisterSerial
   generic map( bit_width => bit_width )
   port map(
      i_clock => clock_tb,
      i_resetLow => resetLow_tb,
      i_shift => shift_tb,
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
    resetLow_tb <= '1';   
    wait for clock_period / 2;
    wait for clock_period / 4;

    d_tb <= '1'; shift_tb <= '1';  
    wait for clock_period / 2;
    assert o_tb = "10000000" report "test 1: load/shift failed";

    d_tb <= '0'; shift_tb <= '0';
    wait for clock_period;
    assert o_tb = "10000000" report "test 2: keep state failed";

    d_tb <= '0'; shift_tb <= '1';
    wait for clock_period;
    assert o_tb = "01000000" report "test 3: shift without data failed";

    d_tb <= '1'; shift_tb <= '0';
    wait for clock_period;
    assert o_tb = "01000000" report "test 4: data without shift failed";

    d_tb <= '0'; shift_tb <= '1';
    wait for clock_period;
    assert o_tb = "00100000" report "test 5: shift without data 2 failed";

    resetLow_tb <= '0'; d_tb <= '1'; shift_tb <= '1';
    wait for clock_period / 4;
    assert o_tb = "00000000" report "test 6: asynchronous reset failed";
    resetLow_tb <= '1'; d_tb <= '0'; shift_tb <= '0';  
    wait for clock_period / 4;
    d_tb <= '1'; shift_tb <= '1';  
    wait for clock_period / 4;

    wait for clock_period;
    resetLow_tb <= '0'; d_tb <= '1'; shift_tb <= '1';
    wait for clock_period / 4;
    assert o_tb = "00000000" report "test 7: reset on rising edge failed";

    resetLow_tb <= '1'; d_tb <= '0'; shift_tb <= '0';  

    sim_end <= true;
    wait;
  end process stimulus;


end architecture;

