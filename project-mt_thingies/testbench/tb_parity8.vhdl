-- verified 2026-12-07
library ieee;
use ieee.std_logic_1164.all;
entity tb_parity8 is
  generic ( bit_width : integer := 8 );
end tb_parity8;

architecture testbench of tb_parity8 is 
  signal tb_clock : std_logic := '0';
  signal tb_resetLow : std_logic := '1';

  signal tb_data : std_logic_vector(bit_width-1 downto 0) := (others => '0');
  signal tb_useEvenParity : std_logic := '0';
  signal tb_parity : std_logic := '0';

  signal sim_end : BOOLEAN := false;
  constant CLOCK_PERIOD : time := 20 ns;
  constant KB_CLOCK_PERIOD : time := 10000 ns;

component parity_nBit is
  generic ( bit_width : integer := 16 ) ;
  port(
    i_d : in std_logic_vector(bit_width-1 downto 0);
    i_useEvenParity : in std_logic;
    o_parity : out std_logic
  );
end component;
begin

  dut: parity_nBit
  generic map( bit_width => bit_width )
    port map(
    i_d => tb_data,
    i_useEvenParity => tb_useEvenParity,
    o_parity => tb_parity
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
  
  stimulus: 
  process begin
    tb_data <= "00000001"; tb_useEvenParity <= '1';
    wait for CLOCK_PERIOD / 2;
    assert tb_parity = '1' report "test 1: even parity test failed, 00000001/1 should be 1";

    tb_data <= "00000011"; tb_useEvenParity <= '1';
    wait for CLOCK_PERIOD / 2;
    assert tb_parity = '0' report "test 2: even parity test failed, 00000011/1 should be 1";

    tb_data <= "00000011"; tb_useEvenParity <= '0';
    wait for CLOCK_PERIOD / 2;
    assert tb_parity = '1' report "test 3: odd parity test failed, 00000011/0 should be 1";

    wait for CLOCK_PERIOD / 2;
    sim_end <= true;
    wait;
  end process stimulus;
end testbench;
