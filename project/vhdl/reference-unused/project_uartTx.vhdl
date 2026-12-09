library ieee;
use ieee.std_logic_1164.all;

entity uart_Tx is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick1 : in std_logic;
    i_write : in std_logic;
    i_data : in std_logic_vector(7 downto 0);
    o_txd : out std_logic;
    o_tdre : out std_logic
  );
end entity;

architecture structural of uart_Tx is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component counterN_clr is
    generic ( bit_width : integer := 15 );
    port (
      i_clock, i_resetBar : in std_logic;
      i_enable, i_clear : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component uart_tx_fsm is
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
  signal tdrFull, tdre : std_logic;
  signal fullEnable : std_logic;
  signal tsrEnable : std_logic;
  signal int_countIsDivisbleBy8 : std_logic;
  signal loadTSR, shift, setTDRE, cntEn, cntClr, send : std_logic;
begin
  tdr_bits : for i in 7 downto 0 generate
    tdr_ff : enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => i_data(i),
        i_enable => i_write,
        i_clock => i_clock,
        o_q => tdr(i),
        o_qBar => open
      );
  end generate;

  fullEnable <= i_write or setTDRE;

  full_ff : enARdFF_2
    port map (
      i_resetBar => i_resetBar,
      i_d => i_write,
      i_enable => fullEnable,
      i_clock => i_clock,
      o_q => tdrFull,
      o_qBar => tdre
    );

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

  int_countIsDivisbleBy8 <= count(3);

  fsm : uart_tx_fsm
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick1 => i_tick1,
      i_tdre => tdre,
      i_c => int_countIsDivisbleBy8,
      o_loadTSR => loadTSR,
      o_shift => shift,
      o_setTDRE => setTDRE,
      o_cntEn => cntEn,
      o_cntClr => cntClr,
      o_send => send
    );

  o_txd <= (not send) or tsr(0);
  o_tdre <= tdre;
end architecture;
