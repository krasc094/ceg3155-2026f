library ieee;
use ieee.std_logic_1164.all;

-- transmitter: TDR, TSR and the transmitter control
-- the TDRE flag is in SCSR (project_uart), this block only sends the set pulse
entity project_uartTx is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick1 : in std_logic;
    i_tdrLoad : in std_logic;
    i_tdrData : in std_logic_vector(7 downto 0);
    i_tdre : in std_logic;

    o_TxD : out std_logic;
    o_setTDRE : out std_logic
  );
end entity;

architecture structural of project_uartTx is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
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

  component counterN_clr is
    generic ( bit_width : integer := 15 );
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_clear : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component project_uartTx_control is
    port (
      i_clock, i_resetBar : in std_logic;
      i_tick1 : in std_logic;
      i_tdre, i_c : in std_logic;
      o_loadTSR : out std_logic;
      o_shift : out std_logic;
      o_setTDRE : out std_logic;
      o_cntEn : out std_logic;
      o_cntClr : out std_logic;
      o_send : out std_logic
    );
  end component;

  signal tdr : std_logic_vector(7 downto 0);
  signal tsr, tsr_d : std_logic_vector(9 downto 0);
  signal count : std_logic_vector(3 downto 0);
  signal tsrEnable, c : std_logic;
  signal loadTSR, shift, cntEn, cntClr, send : std_logic;
begin
  tdrReg : register_nBit
    generic map (bit_width => 8)
    port map (
      i_clock => i_clock,
      i_resetLow => i_resetBar,
      i_load => i_tdrLoad,
      i_d => i_tdrData,
      o_d => tdr
    );

  -- TSR: bit 0 = start (0), bits 8..1 = data, bit 9 = stop (1); shifts right, fills with 1
  tsr_d(0) <= (not loadTSR) and tsr(1);

  tsr_mid : for i in 1 to 8 generate
    tsr_d(i) <= (loadTSR and tdr(i-1)) or ((not loadTSR) and tsr(i+1));
  end generate;

  tsr_d(9) <= '1';

  tsrEnable <= loadTSR or shift;

  tsr_bits : for i in 9 downto 0 generate
    tsr_ff : enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => tsr_d(i),
        i_enable => tsrEnable,
        i_clock => i_clock,
        o_q => tsr(i),
        o_qBar => open
      );
  end generate;

  bitCounter : counterN_clr
    generic map ( bit_width => 4 )
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => cntEn,
      i_clear => cntClr,
      o_count => count
    );

  c <= count(3);

  control : project_uartTx_control
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick1 => i_tick1,
      i_tdre => i_tdre,
      i_c => c,
      o_loadTSR => loadTSR,
      o_shift => shift,
      o_setTDRE => o_setTDRE,
      o_cntEn => cntEn,
      o_cntClr => cntClr,
      o_send => send
    );

  o_TxD <= (not send) or tsr(0);
end architecture;
