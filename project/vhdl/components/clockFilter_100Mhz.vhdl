library ieee;
use ieee.std_logic_1164.all;

entity clockFilter_100Mhz is
    port (
        i_clk_100mhz : in std_logic;   -- 100 MHz global clock
        i_kbClk : in  std_logic;   -- raw keyboard clock (HC)
        i_resetBar : in std_logic;   -- global reset, active low
        o_clkFiltered : out std_logic    -- filtered clock
    );
end entity clockFilter_100Mhz;

architecture rtl of clockFilter_100Mhz is

  component shiftRegisterSerial is
    generic ( bit_width : integer := 8);
    port (
      i_clock, i_resetLow : in std_logic;
      i_shift : in std_logic;
      i_d : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

  component allOnes_8 is
    port (
      i_a : in std_logic_vector(7 downto 0);
      o_q : out std_logic
    );
  end component;

  component allZeroes_8 is
    port (
      i_a : in std_logic_vector(7 downto 0);
      o_q : out std_logic
    );
  end component;

  component enARdFF_2 IS
    PORT(
      i_resetBar	: IN	STD_LOGIC;
      i_d		: IN	STD_LOGIC;
      i_enable	: IN	STD_LOGIC;
      i_clock		: IN	STD_LOGIC;
      o_q, o_qBar	: OUT	STD_LOGIC);
  END component;
  
  signal int_clockShould : std_logic := '0';
  signal int_allZeroes, int_allOnes : std_logic := '0';
  signal int_last8 : std_logic_vector(7 downto 0) := "00000000";
  signal int_filtered : std_logic := '0';
begin

  last8 : shiftRegisterSerial
    generic map( bit_width => 8 )
    port map(
      i_clock => i_clk_100mhz,
      i_resetLow => i_resetBar,
      i_shift => '1',
      i_d => i_kbClk,
      o_d => int_last8
    );

  allOnes: allOnes_8
  port map(int_last8, int_allOnes);

  allZeroes: allZeroes_8
  port map(int_last8, int_allZeroes);

  int_clockShould <= int_allOnes or (int_filtered and not int_allZeroes);  

  dClock : enARdFF_2
    port map(
      i_resetBar => i_resetBar,
      i_d => int_clockShould,
      i_enable => '1',
      i_clock => i_clk_100mhz,
      o_q => int_filtered
    );
    
    o_clkFiltered <= int_filtered;

end architecture rtl;
