library ieee;
use ieee.std_logic_1164.all;

entity uart_Tx is
  port (
    i_clock, i_resetBar : in std_logic;
    i_tick1 : in std_logic;
    i_writeTdr : in std_logic;
    i_tdrIn : in std_logic_vector(7 downto 0);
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
  signal int_tsrOut, int_tsrIn : std_logic_vector(9 downto 0);
  signal int_count : std_logic_vector(3 downto 0);
  signal tdrFull, int_tdre : std_logic;
  signal fullEnable : std_logic;
  signal tsrEnable : std_logic;
  signal int_countIsDivisbleBy8 : std_logic;
  signal int_loadTSR, int_shiftTSR, int_tdreOut, int_countEnable, int_countClear, int_send : std_logic;
begin
  tdr_bits : for i in 7 downto 0 generate
    tdr_ff : enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => i_tdrIn(i),
        i_enable => i_writeTdr,
        i_clock => i_clock,
        o_q => tdr(i),
        o_qBar => open
      );
  end generate;

  fullEnable <= i_writeTdr or int_tdreOut;

  full_ff : enARdFF_2
    port map (
      i_resetBar => i_resetBar,
      i_d => i_writeTdr,
      i_enable => fullEnable,
      i_clock => i_clock,
      o_q => tdrFull,
      o_qBar => int_tdre
    );

  int_tsrIn(0) <= (not int_loadTSR) and int_tsrOut(1);

  tsr_mid : for i in 1 to 8 generate
    int_tsrIn(i) <= (int_loadTSR and tdr(i-1)) or ((not int_loadTSR) and int_tsrOut(i+1));
  end generate;

  int_tsrIn(9) <= '1';

  tsrEnable <= int_loadTSR or int_shiftTSR;

  tsr_bits : for i in 9 downto 0 generate
    tsr_ff : enARdFF_2
      port map (
        i_resetBar => i_resetBar,
        i_d => int_tsrIn(i),
        i_enable => tsrEnable,
        i_clock => i_clock,
        o_q => int_tsrOut(i)
      );
  end generate;

  bitCounter : counterN_clr
    generic map ( bit_width => 4 )
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => int_countEnable,
      i_clear => int_countClear,
      o_count => int_count
    );

  int_countIsDivisbleBy8 <= int_count(3);

  fsm : uart_tx_fsm
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick1 => i_tick1,
      i_tdre => int_tdre,
      i_c => int_countIsDivisbleBy8,
      o_loadTSR => int_loadTSR,
      o_shift => int_shiftTSR,
      o_setTDRE => int_tdreOut,
      o_cntEn => int_countEnable,
      o_cntClr => int_countClear,
      o_send => int_send
    );

  o_txd <= (not int_send) or int_tsrOut(0);
  o_tdre <= int_tdre;
end architecture;
