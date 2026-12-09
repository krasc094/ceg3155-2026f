library ieee;
use ieee.std_logic_1164.all;

entity project_uartRx is
  port (
    i_baud8, i_resetBar : in std_logic;
    i_RxD : in std_logic;
    i_scsrData : in std_logic_vector(7 downto 0);

    o_rdrData : out std_logic_vector(7 downto 0);
    o_rdrfSet, o_oeSet, o_feSet : out std_logic
  );
end entity;

architecture structural of project_uartRx is
  component counter4_clr is
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_clear : in std_logic;
      o_count : out std_logic_vector(3 downto 0)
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
    i_baud8, i_resetBar : in std_logic;
    -- i_count : in std_logic_vector(6 downto 0);
    -- o_enableCounter : out std_logic;
    -- o_resetBarCounter : out std_logic;
    i_RxD, i_rdrfRead : in std_logic;
    o_state : out std_logic;
    o_rsrShift, o_rdrLoad, o_feSet, o_oeSet : out std_logic
    );
  end component;

  signal int_resetBar : std_logic;
  signal int_rxdBar, int_sync1, int_sync2, int_rsrInSerial : std_logic;
  signal int_enClockOffsetCount, int_rsrShift, int_rdrLoad : std_logic;

  signal int_state : std_logic;
  signal int_shiftRSR, int_loadRDR, int_setSigFE, int_setSigOE : std_logic;

  signal int_rsrOut : std_logic_vector(7 downto 0);

  -- signal int_rdrfIn, int_oeIn, int_feIn : std_logic;
  signal int_rdrfOut, int_oeOut, int_feOut : std_logic;
  alias int_rdrfIn is i_scsrData(6);
  alias int_oeIn is i_scsrData(1);
  alias int_feIn is i_scsrData(0);

begin

  control: project_uartRx_control
    port map(
      i_baud8 => i_baud8,
      i_resetBar => i_resetBar,
      i_RxD => i_RxD,
      i_rdrfRead => int_rdrfIn,
      o_state => int_state,
      o_rsrShift => int_shiftRSR,
      o_rdrLoad => int_loadRDR,
      o_feSet => o_feSet,
      o_oeSet => o_oeSet
  );

  rsr: shiftRegisterSerial
    generic map (bit_width => 8)
    port map (
      i_clock => i_baud8,
      i_resetLow => i_resetBar,
      i_shift => int_shiftRSR,
      i_d => i_RxD,
      o_d => int_rsrOut
    );

  rdr: register_nBit
    generic map(bit_width => 8)
      port map(
      i_clock => i_baud8,
      i_resetLow => i_resetBar,
      i_load => int_loadRDR,
      i_d => int_rsrOut,
      o_d => o_rdrData
    );

end architecture;
