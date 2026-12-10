-- ==== shift register with parallel in / optional shift extension 
-- verified 2026/12/02 with verilog 08
library ieee;
use ieee.std_logic_1164.all;
entity tb_shiftRegister is
  generic ( bit_width : integer := 4 );
  end tb_shiftRegister;

architecture testbench of tb_shiftRegister is 
  signal clock_tb : std_logic := '0';
  signal resetLow_tb : std_logic := '1';
  signal d_tb, o_tb: std_logic_vector(bit_width-1 downto 0) := (others => '0');
  signal load_TB, shiftL_TB, shiftR_TB, shiftExtension_TB: std_logic := '0'; 
  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;

  component shiftRegister is   
    generic ( bit_width : integer := 4 );
    port ( 
    i_clock, i_resetLow : in std_logic;
    i_load, i_shiftL, i_shiftR : in std_logic;
    i_shiftExtension : in std_logic;

    i_d : in std_logic_vector(bit_width-1 downto 0);
    o_q : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;
begin
  dut: shiftRegister
  port map (
    i_clock => clock_tb,
    i_load => load_TB,
    i_shiftL => shiftL_tb,
    i_shiftR => shiftR_tb,
    i_shiftExtension => shiftExtension_tb,
    
    i_d => d_tb,
    o_q => o_tb,

    i_resetLow => resetLow_tb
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

    d_tb <= "0010"; load_TB <= '1';
    wait for clock_period;
    load_TB <= '0';
    assert o_tb = "0010" report "test 1: load failed";

    shiftL_TB <= '1'; shiftExtension_TB <= '1';
    wait for clock_period; -- rising
    shiftL_TB <= '0'; shiftExtension_TB <= '0';
    assert o_tb = "0101" report "test 2: shift L with extension failed"; 

    shiftL_TB <= '1'; shiftExtension_TB <= '0';
    wait for clock_period; -- rising
    shiftL_TB <= '0'; shiftExtension_TB <= '0';
    assert o_tb = "1010" report "test 2: shift L with extension failed"; 

    resetLow_tb <= '0';
    wait for clock_period; -- rising
    assert o_tb = "0000" report "test 3: reset failed"; 
    resetLow_tb <= '1';

    d_tb <= "1111"; load_TB <= '1';
    wait for clock_period;
    load_TB <= '0'; 
    assert o_tb = "1111" report "test 4: load all failed";

    shiftR_TB <= '1'; shiftExtension_TB <= '0';
    wait for clock_period;
    wait for clock_period;
    assert o_tb = "0011" report "test 5: shift R with no extension failed";
    shiftR_TB <= '0';

    shiftR_TB <= '1'; shiftExtension_TB <= '1';
    wait for clock_period;
    assert o_tb = "1001" report "test 6: shift R with extension failed";
    shiftR_TB <= '0'; shiftExtension_TB <= '0';

    wait for clock_period ;
    -- assert o_tb = "1111" report "keeping state failed";

    sim_end <= true;
    wait;
  end process stimulus;
end testbench;
