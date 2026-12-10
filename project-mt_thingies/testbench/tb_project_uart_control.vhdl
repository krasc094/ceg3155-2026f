library ieee;
use ieee.std_logic_1164.all;

-- UART FSM + UART at 38 400 baud. The lab 3 state is driven directly (one-hot).
-- Checks the messages and the invert feature (a character from the PC toggles it).
entity tb_project_uart_control is
end entity;

architecture testbench of tb_project_uart_control is
  component project_uart_control is
    port (
      i_clock, i_resetBar : in std_logic;
      i_state : in std_logic_vector(3 downto 0);
      i_IRQ : in std_logic;
      o_select : out std_logic;
      o_address : out std_logic_vector(1 downto 0);
      o_rw : out std_logic;
      o_data : out std_logic_vector(7 downto 0);
      i_data : in std_logic_vector(7 downto 0)
    );
  end component;

  component project_uart is
    port (
      i_clock, i_resetBar : in std_logic;
      i_select : in std_logic;
      i_address : in std_logic_vector(1 downto 0);
      i_rw : in std_logic;
      i_data : in std_logic_vector(7 downto 0);
      o_data : out std_logic_vector(7 downto 0);
      i_RxD : in std_logic;
      o_TxD, o_IRQ : out std_logic
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  constant BIT_TIME : time := CLOCK_PERIOD * 2608;
  subtype byte is std_logic_vector(7 downto 0);
  type msg_t is array (0 to 5) of byte;
  type msgs_t is array (0 to 2) of msg_t;
  constant EXPECTED : msgs_t := (
    (x"4D", x"67", x"20", x"53", x"72", x"0D"),   -- Mg Sr
    (x"6D", x"59", x"20", x"73", x"52", x"0D"),   -- mY sR (inverted)
    (x"4D", x"72", x"20", x"53", x"67", x"0D")    -- Mr Sg (back to normal)
  );

  signal sim_end, timeout : boolean := false;
  signal clock_tb : std_logic := '0';
  signal resetBar_tb : std_logic := '0';
  signal state_tb : std_logic_vector(3 downto 0) := "0001";
  signal select_tb, rw_tb, irq_tb : std_logic;
  signal address_tb : std_logic_vector(1 downto 0);
  signal cpuToUart, uartToCpu : byte;
  signal rxd_tb : std_logic := '1';
  signal txd_tb : std_logic;

  function to_char(v : byte) return character is
    variable n : integer := 0;
  begin
    for i in 7 downto 0 loop
      n := n * 2;
      if v(i) = '1' then n := n + 1; end if;
    end loop;
    if n >= 32 and n < 127 then return character'val(n); else return '?'; end if;
  end function;

begin
  fsm: project_uart_control
    port map (
      i_clock => clock_tb, i_resetBar => resetBar_tb,
      i_state => state_tb, i_IRQ => irq_tb,
      o_select => select_tb, o_address => address_tb, o_rw => rw_tb,
      o_data => cpuToUart, i_data => uartToCpu
    );

  uart: project_uart
    port map (
      i_clock => clock_tb, i_resetBar => resetBar_tb,
      i_select => select_tb, i_address => address_tb, i_rw => rw_tb,
      i_data => cpuToUart, o_data => uartToCpu,
      i_RxD => rxd_tb, o_TxD => txd_tb, o_IRQ => irq_tb
    );

  clock_process: process
  begin
    while not (sim_end or timeout) loop
      clock_tb <= '0'; wait for CLOCK_PERIOD / 2;
      clock_tb <= '1'; wait for CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process;

  -- lab 3 state and the PC keyboard
  stimulus: process
    procedure pc_send(b : byte) is
    begin
      rxd_tb <= '0'; wait for BIT_TIME;
      for i in 0 to 7 loop
        rxd_tb <= b(i); wait for BIT_TIME;
      end loop;
      rxd_tb <= '1'; wait for BIT_TIME;
    end procedure;
  begin
    wait for 100 ns;
    resetBar_tb <= '1';                -- main green: "Mg Sr"
    wait for BIT_TIME * 75;
    pc_send(x"78");                    -- 'x' toggles invert on
    wait for BIT_TIME * 5;
    state_tb <= "0010";                -- main yellow: "mY sR"
    wait for BIT_TIME * 75;
    pc_send(x"78");                    -- 'x' toggles invert off
    wait for BIT_TIME * 5;
    state_tb <= "0100";                -- side green: "Mr Sg"
    wait;
  end process;

  -- the PC screen reads TxD
  pc_screen: process
    variable b : byte;
    variable ok : boolean;
    variable errors : integer := 0;
    variable line_s : string(1 to 5);
  begin
    for m in EXPECTED'range loop
      ok := true;
      for k in 0 to 5 loop
        wait until txd_tb = '0';
        wait for BIT_TIME / 2;
        for i in 0 to 7 loop
          wait for BIT_TIME;
          b(i) := txd_tb;
        end loop;
        wait for BIT_TIME;
        if b /= EXPECTED(m)(k) or txd_tb /= '1' then ok := false; end if;
        if k < 5 then line_s(k + 1) := to_char(b); end if;
      end loop;
      if ok then
        report "PASS message " & integer'image(m + 1) & ": """ & line_s & """ + CR";
      else
        report "FAIL message " & integer'image(m + 1) & ": got """ & line_s & """" severity error;
        errors := errors + 1;
      end if;
    end loop;
    report "done, " & integer'image(errors) & " failure(s)";
    sim_end <= true;
    wait;
  end process;

  watchdog: process
  begin
    wait for BIT_TIME * 320;
    if not sim_end then
      report "FAIL timeout: not all 3 messages were received" severity error;
      timeout <= true;
    end if;
    wait;
  end process;
end architecture;
