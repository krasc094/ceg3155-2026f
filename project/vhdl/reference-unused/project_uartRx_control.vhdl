library ieee;
use ieee.std_logic_1164.all;

entity project_uartRx_control is
  port (
    i_baud8, i_resetBar : in std_logic;
    i_RxD : in std_logic;

    i_OE, i_FE, i_RDRF : in std_logic;
    o_OE, o_FE, o_RDRF : out std_logic;

    o_shiftRSR : out std_logic;
    o_loadRDR : out std_logic
  );
end entity;

architecture structural of project_uartRx_control is
  component project_uartRx_fsm is
    port (
      i_baud8, i_resetBar : in std_logic;
      i_RxD, 
      i_waitForOffsetDone, 
      i_offsetBaud8, 
      i_receivedEntireByte,
      i_RDRF : in std_logic;

      o_state : out std_logic;
      o_ldOffsetWait, o_clrClockOffset, o_incClockOffset : out std_logic;
      o_shiftRSR, o_loadRDR, o_FE, o_OE : out std_logic
    );
  end component;

  component binarycounter_nbit is
    generic ( bit_width : integer := 16 ) ;
      port(
        i_clock : in std_logic; 
        i_enable : in std_logic;
        i_resetlow : in std_logic;
        o_count : out std_logic_vector(bit_width-1 downto 0)
      );
  end component;

  component comparator_nBit is
    generic ( bit_width : integer := 4 );
    port (
      i_a, i_b : in std_logic_vector(bit_width-1 downto 0);
      o_gt, o_lt, o_gteq : out std_logic
    );
  end component;

  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  signal int_waitOffsetTimer : std_logic_vector(2 downto 0);
  signal int_clockOffsetOut : std_logic_vector(3 downto 0);
  signal int_offsetWaitIs7, int_offsetCountIs0, int_stopBitDetected : std_logic;
  signal int_ldOffsetWait, int_clrClockOffset, int_incClockOffset : std_logic;

begin
  fsm: project_uartRx_fsm
    port map (
      i_baud8 => i_baud8,
      i_resetBar => i_resetBar,

      i_RxD => i_RxD,
      i_RDRF => i_RDRF,

      i_waitForOffsetDone => int_offsetWaitIs7,
      i_offsetBaud8 => int_offsetCountIs0,
      i_receivedEntireByte => int_stopBitDetected,

      -- o_state => i_,
      -- status signals
      o_ldOffsetWait => int_ldOffsetWait,
      o_clrClockOffset => int_clrClockOffset,
      o_incClockOffset => int_incClockOffset,
       
      o_shiftRSR => o_shiftRSR,
      o_loadRDR => o_loadRDR,
      o_FE => o_FE,
      o_OE => o_OE
    );

  -- o_rdrfNext <= (int_loadRDR) or (int_sigRDRF and not i_rdRDR);
  -- o_oeNext <= (int_setSigOE) or (int_oe and not i_rdSCSR);
  -- o_feNext <= (int_setSigFE) or (int_fe and not i_rdSCSR);

  -- wait 4 baud8 clock cycles before sampling
  -- to read in the middle of a baud cycle

  

  offsetCountIs0: comparator_nBit
    generic map (bit_width => 4)
    port map (
      i_a => int_clockOffsetOut,
      i_b => "0001",
      o_lt => int_offsetCountIs0
    );

  countReceivedBits: comparator_nBit
    generic map (bit_width => 4)
    port map (
      i_a => int_clockOffsetOut,
      i_b => "1000",
      o_gteq => int_stopBitDetected
    );

  waitForOffsetTimer: counter3_ld
    port map (
      i_resetBar => i_resetBar,
      i_clock => i_baud8,
      i_enable => '1',
      i_d => "100",
      i_load => int_ldOffsetWait,
      o_count => int_waitOffsetTimer
    );

  offsetWaitIs7: comparator_nBit
    generic map (bit_width => 3)
    port map (
      i_a => int_clockOffsetOut,
      i_b => "111",
      o_gteq => int_offsetWaitIs7
    );
  

end architecture;
