library ieee;
use ieee.std_logic_1164.all;

entity tb_uart_rx is
end entity;

architecture testbench of tb_uart_rx is

  component uart_rx is
    port (
      GClock, GReset : in std_logic;
      i_rxd : in std_logic;
      i_tick : in std_logic;
      i_rdRDR : in std_logic;
      i_rdSCSR : in std_logic;
      o_rdr : out std_logic_vector(7 downto 0);
      o_rdrf, o_oe, o_fe : out std_logic
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  constant TICK_DIV : integer := 20;
  constant BIT_TIME : time := CLOCK_PERIOD * TICK_DIV * 8;

  signal sim_end : boolean := false;
  signal clock_tb : std_logic := '0';
  signal reset_tb : std_logic := '1';
  signal tick_tb : std_logic := '0';
  signal rxd_tb : std_logic := '1';
  signal rdRDR_tb, rdSCSR_tb : std_logic := '0';
  signal rdr_tb : std_logic_vector(7 downto 0);
  signal rdrf_tb, oe_tb, fe_tb : std_logic;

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

  function to_chr(b : std_logic) return character is
  begin
    if b = '1' then return '1'; elsif b = '0' then return '0'; else return 'X'; end if;
  end function;

begin

  dut: uart_rx
    port map (
      GClock => clock_tb, GReset => reset_tb,
      i_rxd => rxd_tb, i_tick => tick_tb,
      i_rdRDR => rdRDR_tb, i_rdSCSR => rdSCSR_tb,
      o_rdr => rdr_tb, o_rdrf => rdrf_tb, o_oe => oe_tb, o_fe => fe_tb
    );

  clock_process: process
  begin
    while not sim_end loop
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
      tick_tb <= '1'; n := 0;
    else
      tick_tb <= '0'; n := n + 1;
    end if;
    if sim_end then wait; end if;
  end process;

  stimulus: process

    procedure send_byte(b : std_logic_vector(7 downto 0); stop : std_logic) is
    begin
      rxd_tb <= '0'; wait for BIT_TIME;
      for i in 0 to 7 loop
        rxd_tb <= b(i); wait for BIT_TIME;
      end loop;
      rxd_tb <= stop; wait for BIT_TIME;
      rxd_tb <= '1'; wait for BIT_TIME * 2;
    end procedure;

    procedure pulse(signal x : out std_logic) is
    begin
      wait until rising_edge(clock_tb);
      x <= '1';
      wait until rising_edge(clock_tb);
      x <= '0';
    end procedure;

    procedure check(name : string; rdr : std_logic_vector(7 downto 0);
                    rdrf, oe, fe : std_logic) is
    begin
      if rdr_tb = rdr and rdrf_tb = rdrf and oe_tb = oe and fe_tb = fe then
        report "PASS " & name;
      else
        report "FAIL " & name &
               "  got rdr=" & to_str(rdr_tb) & " rdrf=" & to_chr(rdrf_tb) &
               " oe=" & to_chr(oe_tb) & " fe=" & to_chr(fe_tb) &
               "  expected rdr=" & to_str(rdr) & " rdrf=" & to_chr(rdrf) &
               " oe=" & to_chr(oe) & " fe=" & to_chr(fe)
               severity error;
      end if;
    end procedure;

  begin
    wait for 100 ns;
    reset_tb <= '0';
    wait for BIT_TIME * 2;

    send_byte("01010101", '1');
    check("1: receive 0x55", "01010101", '1', '0', '0');
    pulse(rdRDR_tb);
    wait for 50 ns;
    check("2: RDRF cleared after reading RDR", "01010101", '0', '0', '0');

    send_byte("10100011", '1');
    check("3: receive 0xA3", "10100011", '1', '0', '0');
    pulse(rdRDR_tb);

    rxd_tb <= '0'; wait for BIT_TIME / 4;
    rxd_tb <= '1'; wait for BIT_TIME * 12;
    check("4: false start ignored", "10100011", '0', '0', '0');

    send_byte("01000001", '1');
    send_byte("01000010", '1');
    check("5: overrun, RDR keeps first byte", "01000001", '1', '1', '0');
    pulse(rdRDR_tb);
    pulse(rdSCSR_tb);
    wait for 50 ns;
    check("6: flags cleared", "01000001", '0', '0', '0');

    send_byte("01011010", '0');
    check("7: framing error (stop bit = 0)", "01000001", '0', '0', '1');

    report "simulation done";
    sim_end <= true;
    wait;
  end process;

end architecture;
