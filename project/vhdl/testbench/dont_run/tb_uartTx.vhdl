library ieee;
use ieee.std_logic_1164.all;

entity tb_uart_tx is
end entity;

architecture testbench of tb_uart_tx is
  component uart_tx is
    port (
      i_clock, i_resetBar : in std_logic;
      i_tick1 : in std_logic;
      i_write : in std_logic;
      i_data : in std_logic_vector(7 downto 0);
      o_txd : out std_logic;
      o_tdre : out std_logic
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  constant TICK_DIV : integer := 40;
  constant BIT_TIME : time := CLOCK_PERIOD * TICK_DIV;

  type byte_array is array (0 to 5) of std_logic_vector(7 downto 0);
  constant MSG : byte_array := (x"4D", x"67", x"20", x"53", x"72", x"0D");

  signal sim_end, timeout : boolean := false;
  signal clock_tb : std_logic := '0';
  signal resetBar_tb : std_logic := '0';
  signal tick1_tb : std_logic := '0';
  signal write_tb : std_logic := '0';
  signal data_tb : std_logic_vector(7 downto 0) := (others => '0');
  signal txd_tb, tdre_tb : std_logic;

  function to_str(v : std_logic_vector) return string is
    variable s : string(1 to v'length);
    variable k : integer := 1;
  begin
    for i in v'range loop
      if v(i) = '1' then s(k) := '1'; elsif v(i) = '0' then s(k) := '0'; else s(k) := 'X'; end if;
      k := k + 1;
    end loop;
    return s;
  end function;

  function show(v : std_logic_vector(7 downto 0)) return string is
    variable n : integer := 0;
  begin
    for i in 7 downto 0 loop
      n := n * 2;
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    if n = 13 then
      return "CR";
    elsif n >= 32 and n < 127 then
      return "'" & character'val(n) & "'";
    else
      return "?";
    end if;
  end function;

begin

  dut: uart_tx
    port map (
      i_clock => clock_tb, i_resetBar => resetBar_tb, i_tick1 => tick1_tb,
      i_write => write_tb, i_data => data_tb,
      o_txd => txd_tb, o_tdre => tdre_tb
    );

  clock_process: process
  begin
    while not (sim_end or timeout) loop
      clock_tb <= '0'; wait for CLOCK_PERIOD / 2;
      clock_tb <= '1'; wait for CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process;

  tick_process: process
    variable n : integer := 0;
  begin
    wait until rising_edge(clock_tb);
    if n = TICK_DIV - 1 then
      tick1_tb <= '1'; n := 0;
    else
      tick1_tb <= '0'; n := n + 1;
    end if;
    if sim_end or timeout then wait; end if;
  end process;

  -- acts like the CPU: polls TDRE, then writes the next byte
  cpu: process
  begin
    wait for 100 ns;
    resetBar_tb <= '1';
    wait for BIT_TIME * 3;

    if txd_tb = '1' and tdre_tb = '1' then
      report "PASS after reset: TxD = 1 (idle), TDRE = 1";
    else
      report "FAIL after reset: TxD = " & std_logic'image(txd_tb) &
             ", TDRE = " & std_logic'image(tdre_tb) & " (expected '1', '1')" severity error;
    end if;

    for i in MSG'range loop
      wait until rising_edge(clock_tb) and tdre_tb = '1';
      write_tb <= '1';
      data_tb <= MSG(i);
      wait until rising_edge(clock_tb);
      write_tb <= '0';
    end loop;
    wait;
  end process;

  -- acts like the PC: samples TxD in the middle of each bit
  pc: process
    variable b : std_logic_vector(7 downto 0);
    variable stop : std_logic;
    variable errors : integer := 0;
  begin
    for i in MSG'range loop
      wait until txd_tb = '0';
      wait for BIT_TIME / 2;
      if txd_tb /= '0' then
        report "FAIL byte " & integer'image(i) & ": start bit not 0" severity error;
        errors := errors + 1;
      end if;
      for k in 0 to 7 loop
        wait for BIT_TIME;
        b(k) := txd_tb;
      end loop;
      wait for BIT_TIME;
      stop := txd_tb;

      if b = MSG(i) and stop = '1' then
        report "PASS byte " & integer'image(i) & ": got " & to_str(b) &
               " = " & show(b);
      else
        report "FAIL byte " & integer'image(i) & ": got " & to_str(b) &
               " stop=" & std_logic'image(stop) &
               "  expected " & to_str(MSG(i)) & " stop='1'" severity error;
        errors := errors + 1;
      end if;
    end loop;

    report "done, " & integer'image(errors) & " failure(s)";
    sim_end <= true;
    wait;
  end process;

  watchdog: process
  begin
    wait for BIT_TIME * 150;
    if not sim_end then
      report "FAIL timeout: not all 6 bytes were sent" severity error;
      timeout <= true;
    end if;
    wait;
  end process;

end architecture;