library ieee;
use ieee.std_logic_1164.all;

entity project_uart is
port (
  i_clock, i_resetBar : in std_logic;
  io_data : inout std_logic_vector (7 downto 0);
  i_select : in std_logic;
  i_address : in std_logic_vector(1 downto 0);
  i_readWrite : in std_logic;

  i_RxD : in std_logic;
  o_TxD, o_IRQ : out std_logic
);
end entity;

architecture structural of project_uart is
  component project_uartRx is
    port (
      i_baud8, i_resetBar : in std_logic;
      i_RxD : in std_logic;
      i_scsrData : in std_logic_vector(7 downto 0);

      o_rdrData : out std_logic_vector(7 downto 0);
      o_rdrfSet, o_oeSet, o_feSet : out std_logic
    );
  end component;
  
  component project_uartTx is
    port(
      i_baud, i_resetBar : in std_logic;
      i_tdreRead : std_logic;
      i_tdrDataIn : in std_logic_vector(7 downto 0);
      i_tdrLoad : in std_logic;
      o_TxD : out std_logic;
      o_tdreSet : out std_logic
    );
  end component;

  component baudRate100Mhz is
    port(
      i_clk_100Mhz : in std_logic;
      i_sel : in std_logic_vector(2 downto 0);
      
      o_BClk : out std_logic;
      o_BClkx8 : out std_logic
    );
  end component;
  
  component uartAddressDecoder is
    port (
      i_data : in std_logic_vector(7 downto 0);
      o_data : out std_logic_vector(7 downto 0);
      i_address : in std_logic_vector(1 downto 0);
      i_readWrite : in std_logic;

      i_rdrIn : in std_logic_vector(7 downto 0);

      o_tdrLoad : out std_logic;
      o_tdrOut : out std_logic_vector(7 downto 0);

      i_scsrIn : in std_logic_vector(7 downto 0);
      i_sccrIn : in std_logic_vector(7 downto 0);
      o_sccrOut : out std_logic_vector(7 downto 0);
      o_sccrLoad : out std_logic
    );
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

  signal int_sccrLoad : std_logic := '0';
  signal int_sccrIn, int_sccrOut : std_logic_vector(7 downto 0) := (others => '0');
  signal int_data : std_logic_vector(7 downto 0) := (others => '0');

  signal int_tdrLoad : std_logic := '0';
  signal int_tdrIn, int_rdrOut : std_logic_vector(7 downto 0) := (others => '0');

  signal int_scsrLoad : std_logic := '0';
  signal int_scsrIn, int_scsrOut : std_logic_vector(7 downto 0);

  signal int_resetBar : std_logic := '1';
  signal int_baud, int_baud8 : std_logic := '0';

  signal int_tdreSet, int_rdrfSet, int_oeSet, int_feSet : std_logic;

  signal int_tdreRead, int_rdrfRead: std_logic;

begin 
  baud: baudRate100Mhz
    port map(
      i_clk_100Mhz => i_clock,
      i_sel => int_sccrOut(2 downto 0),
      o_BClk => int_baud,
      o_BClkx8 => int_baud8
  );

  rx: project_uartRx
    port map(
      i_baud8 => int_baud8,
      i_resetBar => i_resetBar,
      i_RxD => i_RxD,
      i_scsrData => int_scsrOut,
      o_rdrData => int_rdrOut,
      o_rdrfSet => int_rdrfSet,
      o_oeSet => int_oeSet,
      o_feSet => int_feSet
  );  

  int_scsrIn <= (
    7 => int_tdreSet,
    6 => int_rdrfSet,
    1 => int_oeSet,
    0 => int_feSet,
    others => '0'
  );

  int_tdreRead <= int_sccrOut(7);

  tx: project_uartTx
    port map(
      i_baud => int_baud,
      i_resetBar => i_resetBar,
      i_tdreRead => int_tdreRead,
      i_tdrDataIn => int_tdrIn,
      i_tdrLoad => int_tdrLoad,
      o_TxD => o_TxD,
      o_tdreSet => int_tdreSet
  );

  sccr: register_nBit
  generic map ( bit_width => 8 )
  port map (
    i_d => int_sccrIn,
    i_load  => int_sccrLoad,
    i_resetLow => i_resetBar,
    i_clock => int_baud8,
    o_d => int_sccrOut
  );

  scsr: register_nBit
  generic map ( bit_width => 8 )
  port map (
    i_d => int_scsrIn,
    i_load  => int_scsrLoad,
    i_resetLow => i_resetBar,
    i_clock => int_baud8,
    o_d => int_scsrOut
  );

  int_scsrLoad <= '1';

  addrDec: uartAddressDecoder
    port map(
      i_data => io_data,
      o_data => io_data,
      i_address => i_address,
      i_readWrite => i_readWrite,
      i_rdrIn => int_rdrOut,
      o_tdrLoad => int_tdrLoad,
      o_tdrOut => int_tdrIn,
      i_scsrIn => int_scsrOut,
      i_sccrIn => int_sccrOut,
      o_sccrOut => int_sccrIn,
      o_sccrLoad => int_sccrLoad
  );


end architecture;
