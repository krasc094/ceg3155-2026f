library ieee;
use ieee.std_logic_1164.all;

entity project_uartTx is
  port(
    i_baud, i_resetBar : in std_logic;
    
    i_tdreRead : std_logic;
    i_tdrDataIn : in std_logic_vector(7 downto 0);
    i_tdrLoad : in std_logic;

    o_TxD : out std_logic;
    o_tdreSet : out std_logic
  );
end entity;

architecture structural of project_uartTx is
  component register_nBit is
    generic ( bit_width : integer := 32 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_load : in std_logic;
      i_d : in std_logic_vector(bit_width-1 downto 0);
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component shiftRegister is
    generic ( bit_width : integer := 4 );
    port ( 
    i_clock, i_resetLow : in std_logic;
    i_load, i_shiftL, i_shiftR : in std_logic;
    i_shiftExtension : in std_logic;

    i_d : in std_logic_vector(bit_width-1 downto 0);
    o_q : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

  component parity_nBit is
    generic ( bit_width : integer := 16 ) ;
    port(
      i_d : in std_logic_vector(bit_width-1 downto 0);
      i_useEvenParity : in std_logic;
      o_parity : out std_logic
    );
  end component;
  
  component project_uartTx_control is
    port (
    i_baud, i_resetBar : in std_logic;
    i_tdreRead : in std_logic;
    i_tdrLoad: in std_logic;

    o_tsrLoad, o_tsrShift, 
    o_tdreSet, o_isSending : out std_logic
    ) ;
  end component;

  signal int_tdrOut : std_logic_vector (7 downto 0) := (others => '0');
  signal int_loadTdr: std_logic := '0';

  signal int_tsrIn : std_logic_vector (9 downto 0) := (others => '0');
  signal int_tsrOut : std_logic_vector (9 downto 0) := (others => '0');
  signal int_tsrShift, int_tsrLoad : std_logic := '0';
  signal int_isSending : std_logic := '0';

begin

tdr: register_nBit
  generic map (bit_width => 8)
  port map (
    i_clock => i_baud,
    i_resetLow => i_resetBar,
    i_load => i_tdrLoad,
    i_d => i_tdrDataIn,
    o_d => int_tdrOut
);

ctrl: project_uartTx_control
 port map(
    i_baud => i_baud,
    i_resetBar => i_resetBar,
    i_tdreRead => i_tdreRead,
    i_tdrLoad => i_tdrLoad,
    o_tsrLoad => int_tsrLoad,
    o_tsrShift => int_tsrShift,
    o_tdreSet => o_tdreSet,
    o_isSending => int_isSending
);

int_tsrIn <= (
  9 => '0',
  8 => '1',
  7 downto 0 => int_tdrOut
);

tsr: shiftRegister
    generic map ( bit_width => 10 )
    port map ( 
      i_clock => i_baud,
      i_resetLow => i_resetBar,
      i_load => int_tsrLoad,
      i_shiftR => int_tsrShift,
      i_shiftL => '0',
      i_shiftExtension => '1',
      i_d => int_tsrIn,
      o_q => int_tsrOut
  );

o_TxD <= not(int_isSending) or (int_tsrOut(0) and int_isSending);

end architecture;
