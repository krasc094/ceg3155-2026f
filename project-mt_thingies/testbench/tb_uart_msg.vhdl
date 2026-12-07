library ieee;
use ieee.std_logic_1164.all;

entity tb_uart_msg is
end entity;

architecture testbench of tb_uart_msg is
  component uart_msg is
    port (
      i_clock, i_resetBar : in std_logic;
      i_mstl, i_sstl : in std_logic_vector(2 downto 0);
      i_tdre : in std_logic;
      o_write : out std_logic;
      o_data : out std_logic_vector(7 downto 0);
      o_idle : out std_logic
    );
  end component;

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
  constant HOLD_TIME : time := BIT_TIME * 100;

  subtype byte is std_logic_vector(7 downto 0);
  type msg_t is array (0 to 5) of byte;
  type msgs_t is array (0 to 3) of msg_t;
  constant EXPECTED : msgs_t := (
    (x"4D", x"67", x"20", x"53", x"72", x"0D"),
    (x"4D", x"79", x"20", x"53", x"72", x"0D"),
    (x"4D", x"72", x"20", x"53", x"67", x"0D"),
    (x"4D", x"72", x"20", x"53", x"79", x"0D")
  );

  type lights_t is array (0 to 3) of std_logic_vector(2 downto 0);
  constant MAIN : lights_t := ("100", "010", "001", "001");
  constant SIDE : lights_t := ("001", "001", "100", "010");

  signal sim_end, timeout : boolean := false;
  signal clock_tb : std_logic := '0';
  signal resetBar_tb : std_logic := '0';
  signal tick1_tb : std_logic := '0';
  signal mstl_tb : std_logic_vector(2 downto 0) := "100";
  signal sstl_tb : std_logic_vector(2 downto 0) := "001";
  signal write_tb, tdre_tb, txd_tb : std_logic;
  signal data_tb : byte;

  function to_char(v : byte) return character is
    variable n : integer := 0;
  begin
    for i in 7 downto 0 loop
      n := n * 2;
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    if n >= 32 and n < 127 then
      return character'val(n);
    else
      return '?';
    end if;
  end function;

begin

  msg: uart_msg
    port map (
      i_clock => clock_tb, i_resetBar => resetBar_tb,
      i_mstl => mstl_tb, i_sstl => sstl_tb, i_tdre => tdre_tb,
      o_write => write_tb, o_data => data_tb
    );

  tx: uart_tx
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

  -- acts like the traffic light: main green, main yellow, side green, side yellow
  lights: process
  begin
    wait for 100 ns;
    resetBar_tb <= '1';
    for s in 0 to 3 loop
      mstl_tb <= MAIN(s);
      sstl_tb <= SIDE(s);
      wait for HOLD_TIME;
    end loop;
    wait;
  end process;

  -- acts like the PC terminal
  pc: process
    variable b : byte;
    variable ok : boolean;
    variable errors : integer := 0;
    variable line_s : string(1 to 12);
    variable len : integer;
  begin
    for m in 0 to 3 loop
      ok := true;
      len := 0;
      for k in 0 to 5 loop
        wait until txd_tb = '0';
        wait for BIT_TIME / 2;
        for i in 0 to 7 loop
          wait for BIT_TIME;
          b(i) := txd_tb;
        end loop;
        wait for BIT_TIME;
        if b /= EXPECTED(m)(k) or txd_tb /= '1' then
          ok := false;
        end if;
        if b /= x"0D" then
          len := len + 1;
          line_s(len) := to_char(b);
        end if;
      end loop;

      if ok then
        report "PASS message " & integer'image(m + 1) & ": """ & line_s(1 to len) & """ + CR";
      else
        report "FAIL message " & integer'image(m + 1) & ": got """ & line_s(1 to len) & """" severity error;
        errors := errors + 1;
      end if;
    end loop;

    report "done, " & integer'image(errors) & " failure(s)";
    sim_end <= true;
    wait;
  end process;

  watchdog: process
  begin
    wait for HOLD_TIME * 5;
    if not sim_end then
      report "FAIL timeout: not all 4 messages were received" severity error;
      timeout <= true;
    end if;
    wait;
  end process;

end architecture;
