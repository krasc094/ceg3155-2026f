library ieee;
use ieee.std_logic_1164.all;

-- UART controller (section 6.2.1), one-hot FSM
--   s0 idle       read SCSR  (A1 A0 R/W = 011)
--   s1 polling    read SCSR  (011), check RDRF and the light state
--   s2 init       save the light state, clear the counter (010)
--   s3 wait TDRE  read SCSR  (011)
--   s4 load TDR   write the next byte (000), count + 1
--   s5 read RDR   (001), clears RDRF, toggles invert
entity project_uart_control is
  port (
    i_clock, i_resetBar : in std_logic;
    i_state : in std_logic_vector(3 downto 0);   -- one-hot from lab 3
    i_IRQ : in std_logic;                        -- not used (polling)

    o_select : out std_logic;
    o_address : out std_logic_vector(1 downto 0);
    o_rw : out std_logic;
    o_data : out std_logic_vector(7 downto 0);
    i_data : in std_logic_vector(7 downto 0)
  );
end entity;

architecture structural of project_uart_control is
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

  constant C_M  : std_logic_vector(7 downto 0) := "01001101";
  constant C_S  : std_logic_vector(7 downto 0) := "01010011";
  constant C_g  : std_logic_vector(7 downto 0) := "01100111";
  constant C_y  : std_logic_vector(7 downto 0) := "01111001";
  constant C_r  : std_logic_vector(7 downto 0) := "01110010";
  constant C_SP : std_logic_vector(7 downto 0) := "00100000";
  constant C_CR : std_logic_vector(7 downto 0) := "00001101";
  constant C_00 : std_logic_vector(7 downto 0) := "00000000";

  -- light state: 00 MgSr, 01 MySr, 10 MrSg, 11 MrSy
  signal light, syncA, syncB, syncBBar, saved, savedBar : std_logic_vector(1 downto 0);
  signal stable, change : std_logic;

  signal y, yNext : std_logic_vector(5 downto 0);
  signal y0Bar, y0NextBar : std_logic;
  signal tdre, rdrf, last : std_logic;
  signal invert, invertBar : std_logic;

  signal idx : std_logic_vector(2 downto 0);
  signal selSaved : std_logic_vector(2 downto 0);
  signal mainChar, sideChar, msgByte : std_logic_vector(7 downto 0);
  signal isLetter : std_logic;
begin
  light(1) <= i_state(2) or i_state(3);
  light(0) <= i_state(1) or i_state(3);

  -- lab 3 is on a slower clock: 2 FFs, and only use the state when both agree
  sync_bits : for i in 1 downto 0 generate
    syncA_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => light(i), i_enable => '1',
                i_clock => i_clock, o_q => syncA(i), o_qBar => open);
    syncB_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => syncA(i), i_enable => '1',
                i_clock => i_clock, o_q => syncB(i), o_qBar => open);
  end generate;
  stable <= not ((syncA(1) xor syncB(1)) or (syncA(0) xor syncB(0)));

  -- saved light state, loaded in s2, stored inverted so that reset gives 11
  syncBBar <= not syncB;
  saved_bits : for i in 1 downto 0 generate
    saved_ff : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => syncBBar(i), i_enable => y(2),
                i_clock => i_clock, o_q => savedBar(i), o_qBar => open);
  end generate;
  saved <= not savedBar;

  change <= stable and ((syncB(1) xor saved(1)) or (syncB(0) xor saved(0)));

  tdre <= i_data(7);
  rdrf <= i_data(6);
  last <= idx(2) and idx(0);

  -- next state (one-hot)
  yNext(0) <= (y(1) and (not rdrf) and (not change)) or (y(4) and last) or y(5);
  yNext(1) <= y(0);
  yNext(2) <= y(1) and (not rdrf) and change;
  yNext(3) <= y(2) or (y(3) and (not tdre)) or (y(4) and (not last));
  yNext(4) <= y(3) and tdre;
  yNext(5) <= y(1) and rdrf;

  -- s0 is stored inverted so that reset starts in s0
  y0NextBar <= not yNext(0);
  ff_s0 : enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => y0NextBar, i_enable => '1',
              i_clock => i_clock, o_q => y0Bar, o_qBar => open);
  y(0) <= not y0Bar;

  state_bits : for i in 1 to 5 generate
    ff_s : enARdFF_2
      port map (i_resetBar => i_resetBar, i_d => yNext(i), i_enable => '1',
                i_clock => i_clock, o_q => y(i), o_qBar => open);
  end generate;

  -- byte counter: cleared in s2, + 1 in s4
  idxCounter : counterN_clr
    generic map ( bit_width => 3 )
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_enable => y(4),
      i_clear => y(2),
      o_count => idx
    );

  -- every character read from the PC toggles invert (case of the letters)
  invert_ff : enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => invertBar, i_enable => y(5),
              i_clock => i_clock, o_q => invert, o_qBar => invertBar);

  -- message
  selSaved <= '0' & saved;

  mainMux : mux8_nBit
    port map (
      i_1 => C_g, i_2 => C_y, i_3 => C_r, i_4 => C_r,
      i_5 => C_00, i_6 => C_00, i_7 => C_00, i_8 => C_00,
      sel => selSaved, o => mainChar
    );

  sideMux : mux8_nBit
    port map (
      i_1 => C_r, i_2 => C_r, i_3 => C_g, i_4 => C_y,
      i_5 => C_00, i_6 => C_00, i_7 => C_00, i_8 => C_00,
      sel => selSaved, o => sideChar
    );

  byteMux : mux8_nBit
    port map (
      i_1 => C_M, i_2 => mainChar, i_3 => C_SP, i_4 => C_S,
      i_5 => sideChar, i_6 => C_CR, i_7 => C_00, i_8 => C_00,
      sel => idx, o => msgByte
    );

  -- invert only the letters (not the space at 2 or CR at 5)
  isLetter <= not (((not idx(2)) and idx(1) and (not idx(0))) or (idx(2) and (not idx(1)) and idx(0)));
  o_data(7 downto 6) <= msgByte(7 downto 6);
  o_data(5) <= msgByte(5) xor (invert and isLetter);
  o_data(4 downto 0) <= msgByte(4 downto 0);

  -- bus
  o_select <= '1';
  o_address(1) <= '0';
  o_address(0) <= y(0) or y(1) or y(2) or y(3);
  o_rw <= y(0) or y(1) or y(3) or y(5);
end architecture;
