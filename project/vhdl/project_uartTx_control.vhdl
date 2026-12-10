library ieee;
use ieee.std_logic_1164.all;

entity project_uartTx_control is
  port (
    i_baud, i_resetBar : in std_logic;
    i_tdreRead : in std_logic;
    i_tdrLoad: in std_logic;

    o_tsrLoad, o_tsrShift, 
    o_tdreSet, o_isSending : out std_logic
  ) ;
end entity;

architecture structural of project_uartTx_control is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
  end component;

  component binaryCounter_nBit is
  generic ( bit_width : integer := 16 ) ;
    port(
      i_clock : in std_logic; 
      i_enable : in std_logic;
      i_resetLow : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component comparator_nbit is
    generic (bit_width : integer := 4);
    port (
      i_a, i_b : in  std_logic_vector(bit_width-1 downto 0);
      o_gt     : out std_logic;
      o_lt     : out std_logic;   
      o_gteq   : out std_logic    
    );
  end component;

  signal int_state, int_stateNext: std_logic_vector(1 downto 0) := (others => '0');

  alias s0 is int_state(0);
  alias s1 is int_state(1);
  alias s0_next is int_stateNext(0);
  alias s1_next is int_stateNext(1);

  signal int_enableCounter : std_logic := '0';
  signal int_clearCounterLow : std_logic := '1';
  signal int_count : std_logic_vector(3 downto 0) := (others => '0');

  signal int_countGt0 : std_logic := '0';
  signal int_countAtLeast8 : std_logic := '0';

  signal int_tdreSet : std_logic := '0';
  signal int_tsrLoad : std_logic;
begin
  state: for i in 1 downto 0 generate
  begin
    s_i : enARdFF_2
      port map (
        i_clock => i_baud,
        i_resetBar => i_resetBar,
        i_d => int_stateNext(i),
        o_q => int_state(i),
        i_enable => '1'
      );
  end generate;

  bitCounter : binaryCounter_nBit
    generic map( bit_width => 4)
    port map(
      i_clock => i_baud,
      i_enable => int_enableCounter,
      i_resetLow => int_clearCounterLow,
      o_count => int_count
    );

  -- int_countAtLeast8 <= int_count(3);
  gt9: comparator_nbit
    generic map( bit_width => 4)
    port map(
      i_a => int_count,
      i_b => "1001",
      o_gteq => int_countAtLeast8
  );

  int_enableCounter <= s1;
  int_clearCounterLow <= i_resetBar and (not (s1 and s0)) and not(not s1 and s0);
  int_countGt0 <= int_count(0) or int_count(1) or int_count(2) or int_count(3);

   
  s1_next <= (s0) or (s1 and not int_countAtLeast8);

  s0_next <= (not s1 and (not i_tdreRead or not int_tdreSet)) 
or not s1_next
;
  
  int_tsrLoad <= (s1 and not int_countGt0) or (not i_resetBar);
  o_tsrLoad <= int_tsrLoad;
  --o_tsrLoad <= (not s1 and s0) or (not i_resetBar);
  o_tsrShift <= s1;

  int_tdreSet <= (i_tdreRead and not i_tdrLoad) or int_tsrLoad;    
  o_tdreSet <= int_tdreSet;
  o_isSending <= s1;

end architecture;
