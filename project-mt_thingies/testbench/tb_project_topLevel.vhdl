library ieee;
use ieee.std_logic_1164.all;

entity tb_project_topLevel is
end entity;

architecture testbench of tb_project_topLevel is
  component project_topLevel is
    port (
      GClock : in std_logic;
      GReset : in std_logic;
      SSCS : in std_logic;
      SW1 : in std_logic_vector(3 downto 0);
      SW2 : in std_logic_vector(3 downto 0);
      RxD : in std_logic;
      TxD : out std_logic;
      MSTL : out std_logic_vector(2 downto 0);
      SSTL : out std_logic_vector(2 downto 0);
      AN : out std_logic_vector(7 downto 0);
      SEG : out std_logic_vector(6 downto 0)
    );
  end component;

  constant CLOCK_PERIOD : time := 10 ns;
  constant BIT_TIME : time := CLOCK_PERIOD * 2608;   -- 38400 baud with SEL = 000

  subtype byte is std_logic_vector(7 downto 0);
  type bytes_t is array (0 to 7) of byte;
  constant EXPECTED : bytes_t := (x"4D", x"67", x"20", x"53", x"72", x"0D", x"41", x"62");

  signal sim_end, timeout : boolean := false;
  signal clock_tb : std_logic := '0';
  signal resetBar_tb : std_logic := '0';
  signal rxd_tb : std_logic := '1';
  signal txd_tb : std_logic;
  signal mstl_tb, sstl_tb : std_logic_vector(2 downto 0);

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

  dut: project_topLevel
    port map (
      GClock => clock_tb, GReset => resetBar_tb, SSCS => '0',
      SW1 => "0011", SW2 => "0010",
      RxD => rxd_tb, TxD => txd_tb,
      MSTL => mstl_tb, SSTL => sstl_tb, AN => open, SEG => open
    );

  clock_process: process
  begin
    while not (sim_end or timeout) loop
      clock_tb <= '0'; wait for CLOCK_PERIOD / 2;
      clock_tb <= '1'; wait for CLOCK_PERIOD / 2;
    end loop;
    wait;
  end process;

  -- the PC types 'A' then 'b' once the first message is out
  pc_keyboard: process
    procedure send_byte(b : byte) is
    begin
      rxd_tb <= '0'; wait for BIT_TIME;
      for i in 0 to 7 loop
        rxd_tb <= b(i); wait for BIT_TIME;
      end loop;
      rxd_tb <= '1'; wait for BIT_TIME;
    end procedure;
  begin
    wait for 100 ns;
    resetBar_tb <= '1';
    wait for BIT_TIME * 75;
    send_byte(x"41");
    wait for BIT_TIME * 2;
    send_byte(x"62");
    wait;
  end process;

  -- the PC screen: reads everything on TxD
  pc_screen: process
    variable b : byte;
    variable errors : integer := 0;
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
        if k = 5 then
          report "PASS byte " & integer'image(k) & ": CR";
        else
          report "PASS byte " & integer'image(k) & ": '" & to_char(b) & "'";
        end if;
      else
        report "FAIL byte " & integer'image(k) & ": got '" & to_char(b) &
               "' expected '" & to_char(EXPECTED(k)) & "'" severity error;
        errors := errors + 1;
      end if;
    end loop;

    report "done, " & integer'image(errors) & " failure(s)  (bytes 0-5: first message, 6-7: echo)";
    sim_end <= true;
    wait;
  end process;

  watchdog: process
  begin
    wait for BIT_TIME * 140;
    if not sim_end then
      report "FAIL timeout: not all 8 bytes came out on TxD" severity error;
      timeout <= true;
    end if;
    wait;
  end process;

end architecture;
