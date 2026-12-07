library ieee;
use ieee.std_logic_1164.all;

entity uart_rx is
  port (
    GClock, GReset : in std_logic;
    i_rxd : in std_logic;
    i_tick : in std_logic;
    i_rdRDR : in std_logic;
    i_rdSCSR : in std_logic;

    o_rdr : out std_logic_vector(7 downto 0);
    o_rdrf, o_oe, o_fe : out std_logic
  );
end entity;

architecture structural of uart_rx is

  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component counter3_ld is
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_load : in std_logic;
      i_d : in std_logic_vector(2 downto 0);
      o_count : out std_logic_vector(2 downto 0)
    );
  end component;

  component counter4_clr is
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_clear : in std_logic;
      o_count : out std_logic_vector(3 downto 0)
    );
  end component;

  component comparator_nBit is
    generic ( bit_width : integer := 4 );
    port (
      i_a, i_b : in std_logic_vector(bit_width-1 downto 0);
      o_gt, o_lt, o_gteq : out std_logic
    );
  end component;

  component shiftRegisterSerial is
    generic ( bit_width : integer := 4 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_shift : in std_logic;
      i_d : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component shiftRegister is
    generic ( n : integer := 4 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_load, i_shiftL, i_shiftR : in std_logic;
      i_shiftExtension : in std_logic;
      i_d : in std_logic_vector(n-1 downto 0);
      o_q : out std_logic_vector(n-1 downto 0)
    );
  end component;

  component uart_rx_fsm is
    port (
      i_clock, i_resetBar, i_tick : in std_logic;
      i_R, i_S, i_Z, i_stop, i_F : in std_logic;
      o_state : out std_logic;
      o_ldCt1, o_clrCt2, o_incCt2 : out std_logic;
      o_shift, o_loadRDR, o_setFE, o_setOE : out std_logic
    );
  end component;

  signal int_resetBar : std_logic;
  signal int_rxdBar, int_sync1, int_sync2, int_R : std_logic;
  signal int_ct2En, int_rsrShift, int_rdrLoad : std_logic;

  signal int_ct1 : std_logic_vector(2 downto 0);
  signal int_ct2 : std_logic_vector(3 downto 0);
  signal int_S, int_Z, int_stop : std_logic;

  signal int_state : std_logic;
  signal int_ldCt1, int_clrCt2, int_incCt2 : std_logic;
  signal int_shift, int_loadRDR, int_setFE, int_setOE : std_logic;

  signal int_rsr : std_logic_vector(7 downto 0);

  signal int_rdrf, int_oe, int_fe : std_logic;
  signal int_rdrfNext, int_oeNext, int_feNext : std_logic;

begin

  int_resetBar <= not GReset;

  int_rxdBar <= not i_rxd;
  int_ct2En <= i_tick and (int_incCt2 or int_clrCt2);
  int_rsrShift <= i_tick and int_shift;
  int_rdrLoad <= i_tick and int_loadRDR;

  sync1: enARdFF_2
    port map (i_resetBar => int_resetBar, i_d => int_rxdBar, i_enable => '1',
              i_clock => GClock, o_q => int_sync1);
  sync2: enARdFF_2
    port map (i_resetBar => int_resetBar, i_d => int_sync1, i_enable => '1',
              i_clock => GClock, o_q => int_sync2);
  int_R <= not int_sync2;

  counter1: counter3_ld
    port map (
      i_clock => GClock,
      i_resetBar => int_resetBar,
      i_enable => i_tick,
      i_load => int_ldCt1,
      i_d => "100",
      o_count => int_ct1
    );

  int_S <= int_ct1(2) and int_ct1(1) and int_ct1(0);

  counter2: counter4_clr
    port map (
      i_clock => GClock,
      i_resetBar => int_resetBar,
      i_enable => int_ct2En,
      i_clear => int_clrCt2,
      o_count => int_ct2
    );

  int_Z <= not (int_ct2(3) or int_ct2(2) or int_ct2(1) or int_ct2(0));

  isStopBit: comparator_nBit
    generic map (bit_width => 4)
    port map (i_a => int_ct2, i_b => "1001", o_gteq => int_stop);

  fsm: uart_rx_fsm
    port map (
      i_clock => GClock,
      i_resetBar => int_resetBar,
      i_tick => i_tick,
      i_R => int_R,
      i_S => int_S,
      i_Z => int_Z,
      i_stop => int_stop,
      i_F => int_rdrf,
      o_state => int_state,
      o_ldCt1 => int_ldCt1,
      o_clrCt2 => int_clrCt2,
      o_incCt2 => int_incCt2,
      o_shift => int_shift,
      o_loadRDR => int_loadRDR,
      o_setFE => int_setFE,
      o_setOE => int_setOE
    );

  rsr: shiftRegisterSerial
    generic map (bit_width => 8)
    port map (
      i_clock => GClock,
      i_resetLow => int_resetBar,
      i_shift => int_rsrShift,
      i_d => int_R,
      o_d => int_rsr
    );

  rdr: shiftRegister
    generic map (n => 8)
    port map (
      i_clock => GClock,
      i_resetLow => int_resetBar,
      i_load => int_rdrLoad,
      i_shiftL => '0',
      i_shiftR => '0',
      i_shiftExtension => '0',
      i_d => int_rsr,
      o_q => o_rdr
    );

  int_rdrfNext <= (i_tick and int_loadRDR) or (int_rdrf and not i_rdRDR);
  int_oeNext   <= (i_tick and int_setOE) or (int_oe and not i_rdSCSR);
  int_feNext   <= (i_tick and int_setFE) or (int_fe and not i_rdSCSR);

  rdrfFF: enARdFF_2
    port map (i_resetBar => int_resetBar, i_d => int_rdrfNext, i_enable => '1',
              i_clock => GClock, o_q => int_rdrf);
  oeFF: enARdFF_2
    port map (i_resetBar => int_resetBar, i_d => int_oeNext, i_enable => '1',
              i_clock => GClock, o_q => int_oe);
  feFF: enARdFF_2
    port map (i_resetBar => int_resetBar, i_d => int_feNext, i_enable => '1',
              i_clock => GClock, o_q => int_fe);

  o_rdrf <= int_rdrf;
  o_oe <= int_oe;
  o_fe <= int_fe;

end architecture;