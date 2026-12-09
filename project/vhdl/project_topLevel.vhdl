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

  component register_nBit is
    generic ( bit_width : integer := 32 );
    port (
      i_clock, i_resetLow : in std_logic;
      i_load : in std_logic;

      i_d : in std_logic_vector(bit_width-1 downto 0);
      o_d : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component clockDiv_100mhz is
    port (
      i_clk_100mhz : in	std_logic;
      o_clk_25Mhz : out std_logic;
      o_clk_20hz : out std_logic;
      o_clk_10hz : out std_logic;
      o_clk_5hz : out std_logic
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

  signal int_clock: std_logic := '0';
  signal int_resetBar : std_logic := '1';
  signal int_baud, int_baud8 : std_logic := '0';

  signal int_loadSccr : std_logic := '0';
  signal int_sccrIn, int_sccrOut : std_logic_vector(7 downto 0) := (others => '0');

  signal int_loadTdr : std_logic := '0';
  signal int_tdrIn, int_rdrOut : std_logic_vector(7 downto 0) := (others => '0');

 
  signal int_loadScsr : std_logic := '0';
  signal int_scsrIn, int_scsrOut : std_logic_vector(7 downto 0);
  -- todo: write aliases   
begin
-- RSR: shtRegisterSerial
  
  clkDiv : clockDiv_100mhz
    port map (
    i_clk_100mhz => GClock,
    o_clk_25Mhz => int_clock
  );

  baud: baudRate100Mhz
   port map(
      i_clk_100Mhz => GClock,
      i_sel => int_sccrOut(2 downto 0),
      o_BClk => int_baud,
      o_BClkx8 => int_baud8
  );

  rx: project_uartRx
    port map(
      i_baud8 => int_baud8,
      i_resetBar => GReset,
      i_RxD => RxD,
      i_scsrData => int_scsrOut,
      o_rdrData => int_rdrOut,
      o_rdrfSet => int_sccrIn(6),
      o_oeSet => int_sccrIn(1),
      o_feSet => int_sccrIn(0)
  );  

  tx: project_uartTx
   port map(
      i_baud => int_baud,
      i_resetBar => GReset,
      i_tdreRead => int_scsrOut(7),
      i_tdrDataIn => int_tdrIn,
      i_tdrLoad => int_loadTdr,
      o_TxD => TxD,
      o_tdreSet => int_sccrIn(7)
  );

  sccr: register_nBit
  generic map ( bit_width => 8 )
  port map (
    i_d => int_sccrIn,
    i_load  => int_loadSccr,
    i_resetLow => GReset,
    i_clock => int_baud8,
    o_d => int_sccrOut
  );

  scsr: register_nBit
  generic map ( bit_width => 8 )
  port map (
    i_d => int_scsrIn,
    i_load  => int_loadScsr,
    i_resetLow => GReset,
    i_clock => int_baud8,
    o_d => int_scsrOut
  );


end architecture structural;
