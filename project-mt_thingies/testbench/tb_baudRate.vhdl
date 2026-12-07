library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_baudRate is
end tb_baudRate;

architecture testbench of tb_baudRate is
  component baudRate100Mhz is
    port(
      i_clk_100Mhz : in std_logic;
      i_resetBar : in std_logic;
      i_sel : in std_logic_vector(2 downto 0);
      o_tick1 : out std_logic;
      o_tick8 : out std_logic
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;

  type int_array is array (0 to 7) of integer;
  constant PERIOD : int_array := (326, 650, 1302, 2604, 5208, 10416, 20834, 41666);
  constant TARGET : int_array := (38400, 19200, 9600, 4800, 2400, 1200, 600, 300);

  signal sim_end : boolean := false;
  signal tb_clock : std_logic := '0';
  signal tb_resetBar : std_logic := '0';
  signal tb_sel : std_logic_vector(2 downto 0) := "000";
  signal tb_tick1, tb_tick8 : std_logic;
begin

  dut: baudRate100Mhz
    port map(
      i_clk_100Mhz => tb_clock,
      i_resetBar => tb_resetBar,
      i_sel => tb_sel,
      o_tick1 => tb_tick1,
      o_tick8 => tb_tick8
    );

  clock_process: process
  begin
    while not sim_end loop
      tb_clock <= '0'; wait for CLOCK_PERIOD / 2;
      tb_clock <= '1'; wait for CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process;

  stimulus: process
    variable n8, n1, errors : integer := 0;

    procedure measure(signal t : in std_logic; n : out integer) is
      variable c : integer := 0;
    begin
      wait until rising_edge(tb_clock) and t = '1';
      loop
        wait until rising_edge(tb_clock);
        c := c + 1;
        exit when t = '1';
      end loop;
      n := c;
    end procedure;

  begin
    wait for 100 ns;
    tb_resetBar <= '1';

    for i in 0 to 7 loop
      tb_sel <= std_logic_vector(to_unsigned(i, 3));
      measure(tb_tick8, n8);
      measure(tb_tick1, n1);

      if n8 = PERIOD(i) and n1 = 8 * PERIOD(i) then
        report "PASS sel=" & integer'image(i) &
               "  tick8 every " & integer'image(n8) &
               "  tick1 every " & integer'image(n1) &
               "  baud=" & integer'image(100000000 / n1) &
               " (target " & integer'image(TARGET(i)) & ")";
      else
        report "FAIL sel=" & integer'image(i) &
               "  tick8 every " & integer'image(n8) & " (expected " & integer'image(PERIOD(i)) & ")" &
               "  tick1 every " & integer'image(n1) & " (expected " & integer'image(8 * PERIOD(i)) & ")"
               severity error;
        errors := errors + 1;
      end if;
    end loop;

    report "done, " & integer'image(errors) & " failure(s)";
    sim_end <= true;
    wait;
  end process;

end architecture;
