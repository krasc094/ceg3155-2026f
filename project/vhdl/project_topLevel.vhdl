library ieee;
use ieee.std_logic_1164.all;
entity project_topLevel is
  port(
    GClock : in std_logic;
    GReset : in std_logic;
    SSCS : in std_logic;
    SW1 : in std_logic_vector(3 downto 0);
    SW2 : in std_logic_vector(3 downto 0);
    RxD : in std_logic;

    TxD : out std_logic;
    MSTL: out std_logic_vector(2 downto 0);
    SSTL: out std_logic_vector(2 downto 0);
    BCD1: out std_logic_vector(3 downto 0);
    BCD2: out std_logic_vector(3 downto 0)
  );
end project_topLevel;

architecture structural of project_topLevel is
  component shiftRegisterSerial is
    generic ( bit_width : integer := 4);
    port (
      i_clock, i_resetLow : in std_logic;
      i_shift : in std_logic;
      i_d : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
  );
end component;
begin

-- RSR: shiftRegisterSerial
  TxD <= '1';
  tsr: shiftRegisterSerial
  port map(
    i_clock => '1',
    i_resetLow => '1',
    i_shift => '0',
    i_d => '1'
  );



end architecture structural;
