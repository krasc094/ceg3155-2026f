library ieee;
use ieee.std_logic_1164.all;

-- project_uart through its bus (table 3), at 38 400 baud
entity tb_project_uart is
end entity;

architecture testbench of tb_project_uart is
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

  signal sim_end, timeout : boolean := false;
  signal clock_tb : std_logic := '0';
  signal resetBar_tb : std_logic := '0';
  signal select_tb, rw_tb : std_logic := '0';
  signal address_tb : std_logic_vector(1 downto 0) := "00";
  signal dataIn_tb : byte := (others => '0');
  signal dataOut_tb : byte;
  signal rxd_tb : std_logic := '1';
  signal txd_tb, irq_tb : std_logic;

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

begin
  dut: project_uart
    port map (
      i_clock => clock_tb, i_resetBar => resetBar_tb,
      i_select => select_tb, i_address => address_tb, i_rw => rw_tb,
      i_data => dataIn_tb, o_data => dataOut_tb,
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

  cpu: process
    variable d : byte;
    variable errors : integer := 0;

    procedure bus_write(a : std_logic_vector(1 downto 0); v : byte) is
    begin
      wait until rising_edge(clock_tb);
      select_tb <= '1'; address_tb <= a; rw_tb <= '0'; dataIn_tb <= v;
      wait until rising_edge(clock_tb);
      select_tb <= '0';
    end procedure;

    procedure bus_read(a : std_logic_vector(1 downto 0); v : out byte) is
    begin
      wait until rising_edge(clock_tb);
      select_tb <= '1'; address_tb <= a; rw_tb <= '1';
      wait for 1 ns;
      v := dataOut_tb;
      wait until rising_edge(clock_tb);
      select_tb <= '0';
    end procedure;

    procedure check(name : string; got, expected : byte) is
    begin
      if got = expected then
        report "PASS " & name & " = " & to_str(got);
      else
        report "FAIL " & name & ": got " & to_str(got) & ", expected " & to_str(expected) severity error;
        errors := errors + 1;
      end if;
    end procedure;

    procedure check_bit(name : string; got, expected : std_logic) is
    begin
      if got = expected then
        report "PASS " & name;
      else
        report "FAIL " & name & ": got " & std_logic'image(got) severity error;
        errors := errors + 1;
      end if;
    end procedure;

    procedure send_tdr(v : byte) is
      variable s : byte;
    begin
      loop
        bus_read("01", s);
        exit when s(7) = '1';
      end loop;
      bus_write("00", v);
    end procedure;

    procedure pc_send(b : byte; stop : std_logic) is
    begin
      rxd_tb <= '0'; wait for BIT_TIME;
      for i in 0 to 7 loop
        rxd_tb <= b(i); wait for BIT_TIME;
      end loop;
      rxd_tb <= stop; wait for BIT_TIME;
      rxd_tb <= '1'; wait for BIT_TIME;
    end procedure;

  begin
    wait for 100 ns;
    resetBar_tb <= '1';
    wait for 100 ns;

    bus_read("01", d); check("SCSR after reset (TDRE = 1)", d, "10000000");
    bus_read("10", d); check("SCCR after reset (38 400 baud)", d, "00000000");
    bus_read("01", d); wait for 1 ns;
    check_bit("IRQ = 0 with TIE = RIE = 0", irq_tb, '0');

    -- transmit "Hi" (checked by the pc_screen process)
    send_tdr(x"48");
    send_tdr(x"69");
    wait for BIT_TIME * 25;

    -- receive 'A'
    pc_send(x"41", '1');
    bus_read("01", d); check("SCSR after 'A' (RDRF = 1)", d, "11000000");
    bus_read("00", d); check("RDR = 'A'", d, x"41");
    bus_read("01", d); check("SCSR after reading RDR (RDRF = 0)", d, "10000000");

    -- framing error: stop bit = 0
    pc_send(x"5A", '0');
    wait for BIT_TIME * 2;
    bus_read("01", d); check("SCSR after a bad stop bit (FE = 1)", d, "10000001");
    bus_read("00", d);
    bus_read("01", d); check("SCSR after reading RDR (FE cleared)", d, "10000000");

    -- overrun + receive interrupt
    pc_send(x"42", '1');
    pc_send(x"43", '1');
    bus_read("01", d); check("SCSR after 2 bytes, no read (RDRF = 1, OE = 1)", d, "11000010");
    bus_write("10", "01000000");
    wait for 1 ns;
    check_bit("IRQ = 1 with RIE = 1 and RDRF = 1", irq_tb, '1');
    bus_read("00", d); check("RDR keeps the first byte 'B'", d, x"42");
    wait for 1 ns;
    check_bit("IRQ = 0 after reading RDR", irq_tb, '0');

    -- transmit interrupt
    bus_write("10", "10000000");
    wait for 1 ns;
    check_bit("IRQ = 1 with TIE = 1 and TDRE = 1", irq_tb, '1');
    bus_write("10", "00000000");

    report "cpu done, " & integer'image(errors) & " failure(s)";
    sim_end <= true;
    wait;
  end process;

  -- the PC screen reads TxD
  pc_screen: process
    type bytes_t is array (0 to 1) of byte;
    constant EXPECTED : bytes_t := (x"48", x"69");
    variable b : byte;
  begin
    for k in EXPECTED'range loop
      wait until txd_tb = '0';
      wait for BIT_TIME / 2;
      for i in 0 to 7 loop
        wait for BIT_TIME;
        b(i) := txd_tb;
      end loop;
      wait for BIT_TIME;
      if b = EXPECTED(k) and txd_tb = '1' then
        report "PASS TxD byte " & integer'image(k) & " = " & to_str(b);
      else
        report "FAIL TxD byte " & integer'image(k) & ": got " & to_str(b) &
               ", expected " & to_str(EXPECTED(k)) severity error;
      end if;
    end loop;
    wait;
  end process;

  watchdog: process
  begin
    wait for BIT_TIME * 200;
    if not sim_end then
      report "FAIL timeout" severity error;
      timeout <= true;
    end if;
    wait;
  end process;
end architecture;
