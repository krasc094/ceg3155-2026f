library ieee;
use ieee.std_logic_1164.all;

-- receiver: RSR, RDR and the receiver control
-- the RDRF, OE and FE flags are in SCSR (project_uart), this block only sends set pulses
entity project_uartRx is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick8 : in std_logic;
    i_RxD : in std_logic;
    i_rdrf : in std_logic;

    o_rdr : out std_logic_vector(7 downto 0);
    o_setRDRF, o_setOE, o_setFE : out std_logic
  );
end entity;

architecture structural of project_uartRx is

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

  component register_nBit is
    generic ( bit_width : integer := 32 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_load : in std_logic;
      i_d : in std_logic_vector(bit_width-1 downto 0);
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component project_uartRx_control is
    port (
      i_clock, i_resetBar, i_tick : in std_logic;
      i_R, i_S, i_Z, i_stop, i_F : in std_logic;
      o_state : out std_logic;
      o_ldCt1, o_clrCt2, o_incCt2 : out std_logic;
      o_shift, o_loadRDR, o_setFE, o_setOE : out std_logic
    );
  end component;

  signal int_rxdBar, int_sync1, int_sync2, int_R : std_logic;
  signal int_ct2En, int_rsrShift, int_rdrLoad : std_logic;

  signal int_ct1 : std_logic_vector(2 downto 0);
  signal int_ct2 : std_logic_vector(3 downto 0);
  signal int_S, int_Z, int_stop : std_logic;

  signal int_state : std_logic;
  signal int_ldCt1, int_clrCt2, int_incCt2 : std_logic;
  signal int_shift, int_loadRDR, int_setFE, int_setOE : std_logic;

  signal int_rsr : std_logic_vector(7 downto 0);

begin

  int_rxdBar <= not i_RxD;
  int_ct2En <= i_tick8 and (int_incCt2 or int_clrCt2);
  int_rsrShift <= i_tick8 and int_shift;
  int_rdrLoad <= i_tick8 and int_loadRDR;

  -- synchronizer stores NOT RxD so that reset (0) means idle line
  sync1: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_rxdBar, i_enable => '1',
              i_clock => i_clock, o_q => int_sync1);
  sync2: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_sync1, i_enable => '1',
              i_clock => i_clock, o_q => int_sync2);
  int_R <= not int_sync2;

  counter1: counter3_ld
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => i_tick8,
      i_load => int_ldCt1,
      i_d => "100",
      o_count => int_ct1
    );

  int_S <= int_ct1(2) and int_ct1(1) and int_ct1(0);

  counter2: counter4_clr
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => int_ct2En,
      i_clear => int_clrCt2,
      o_count => int_ct2
    );

  int_Z <= not (int_ct2(3) or int_ct2(2) or int_ct2(1) or int_ct2(0));

  isStopBit: comparator_nBit
    generic map (bit_width => 4)
    port map (i_a => int_ct2, i_b => "1001", o_gteq => int_stop);

  control: project_uartRx_control
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick => i_tick8,
      i_R => int_R,
      i_S => int_S,
      i_Z => int_Z,
      i_stop => int_stop,
      i_F => i_rdrf,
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
      i_clock => i_clock,
      i_resetLow => i_resetBar,
      i_shift => int_rsrShift,
      i_d => int_R,
      o_d => int_rsr
    );

  rdr: register_nBit
    generic map (bit_width => 8)
    port map (
      i_clock => i_clock,
      i_resetLow => i_resetBar,
      i_load => int_rdrLoad,
      i_d => int_rsr,
      o_d => o_rdr
    );

  o_setRDRF <= int_rdrLoad;
  o_setOE <= i_tick8 and int_setOE;
  o_setFE <= i_tick8 and int_setFE;

end architecture;
