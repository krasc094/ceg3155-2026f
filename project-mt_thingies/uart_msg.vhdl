library ieee;
use ieee.std_logic_1164.all;

-- sends "Mg Sr", "My Sr", "Mr Sg" or "Mr Sy" + CR to uart_tx on every light change
entity uart_msg is
  port (
    i_clock, i_resetBar : in std_logic;
    i_mstl, i_sstl : in std_logic_vector(2 downto 0);
    i_tdre : in std_logic;
    o_write : out std_logic;
    o_data : out std_logic_vector(7 downto 0);
    o_idle : out std_logic
  );
end entity;

architecture structural of uart_msg is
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

  component mux8_nBit is
    generic (bit_width : integer := 8);
    port (
      i_1, i_2, i_3, i_4,
      i_5, i_6, i_7, i_8 : in std_logic_vector(bit_width-1 downto 0);
      sel : in std_logic_vector(2 downto 0);
      o : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component uart_msg_fsm is
    port (
      i_clock, i_resetBar : in std_logic;
      i_change, i_tdre, i_last : in std_logic;
      o_loadPrev, o_clrIdx, o_incIdx, o_write : out std_logic
    );
  end component;

  constant C_M  : std_logic_vector(7 downto 0) := "01001101";
  constant C_S  : std_logic_vector(7 downto 0) := "01010011";
  constant C_g  : std_logic_vector(7 downto 0) := "01100111";
  constant C_y  : std_logic_vector(7 downto 0) := "01111001";
  constant C_r  : std_logic_vector(7 downto 0) := "01110010";
  constant C_SP : std_logic_vector(7 downto 0) := "00100000";
  constant C_CR : std_logic_vector(7 downto 0) := "00001101";
  constant C_00 : std_logic_vector(7 downto 0) := "00000000";

  signal state, syncA, syncB, stateBar, prev, prevBar : std_logic_vector(1 downto 0);
  signal stable : std_logic;
  signal selPrev : std_logic_vector(2 downto 0);
  signal idx : std_logic_vector(2 downto 0);
  signal mainChar, sideChar : std_logic_vector(7 downto 0);
  signal change, last : std_logic;
  signal loadPrev, clrIdx, incIdx : std_logic;
begin
  -- 00 main green, 01 main yellow, 10 side green, 11 side yellow
  state(1) <= i_mstl(0);
  state(0) <= i_mstl(1) or i_sstl(1);

  -- the lights come from the 1 Hz domain: 2-stage synchronizer, and only
  -- trust the state when both stages agree
  sync_bits : for i in 1 downto 0 generate
    syncA_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => state(i), i_enable => '1',
                i_clock => i_clock, o_q => syncA(i), o_qBar => open);
    syncB_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => syncA(i), i_enable => '1',
                i_clock => i_clock, o_q => syncB(i), o_qBar => open);
  end generate;

  stable <= not ((syncA(1) xor syncB(1)) or (syncA(0) xor syncB(0)));
  stateBar <= not syncB;

  -- prev is stored inverted so that reset gives prev = 11
  prev_bits : for i in 1 downto 0 generate
    prev_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => stateBar(i), i_enable => loadPrev,
                i_clock => i_clock, o_q => prevBar(i), o_qBar => open);
  end generate;
  prev <= not prevBar;

  change <= stable and ((syncB(1) xor prev(1)) or (syncB(0) xor prev(0)));

  idxCounter : counterN_clr
    generic map ( bit_width => 3 )
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => incIdx,
      i_clear => clrIdx,
      o_count => idx
    );

  last <= idx(2) and idx(0);
  o_idle <= clrIdx;

  fsm : uart_msg_fsm
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_change => change,
      i_tdre => i_tdre,
      i_last => last,
      o_loadPrev => loadPrev,
      o_clrIdx => clrIdx,
      o_incIdx => incIdx,
      o_write => o_write
    );

  selPrev <= '0' & prev;

  mainMux : mux8_nBit
    generic map ( bit_width => 8 )
    port map (
      i_1 => C_g, i_2 => C_y, i_3 => C_r, i_4 => C_r,
      i_5 => C_00, i_6 => C_00, i_7 => C_00, i_8 => C_00,
      sel => selPrev, o => mainChar
    );

  sideMux : mux8_nBit
    generic map ( bit_width => 8 )
    port map (
      i_1 => C_r, i_2 => C_r, i_3 => C_g, i_4 => C_y,
      i_5 => C_00, i_6 => C_00, i_7 => C_00, i_8 => C_00,
      sel => selPrev, o => sideChar
    );

  byteMux : mux8_nBit
    generic map ( bit_width => 8 )
    port map (
      i_1 => C_M, i_2 => mainChar, i_3 => C_SP, i_4 => C_S,
      i_5 => sideChar, i_6 => C_CR, i_7 => C_00, i_8 => C_00,
      sel => idx, o => o_data
    );
end architecture;
