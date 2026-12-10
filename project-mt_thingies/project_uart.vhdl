library ieee;
use ieee.std_logic_1164.all;

-- UART (figure 3): baud rate generator, receiver, transmitter, SCCR, SCSR,
-- address decoder and IRQ. Everything runs on i_clock (100 MHz);
-- the baud rates are one-cycle enable pulses (tick8, tick1).
-- The data bus is split in two (i_data / o_data): there is no tri-state inside the FPGA.
entity project_uart is
  port (
    i_clock, i_resetBar : in std_logic;

    i_select : in std_logic;
    i_address : in std_logic_vector(1 downto 0);
    i_rw : in std_logic;
    i_data : in std_logic_vector(7 downto 0);
    o_data : out std_logic_vector(7 downto 0);

    i_RxD : in std_logic;
    o_TxD, o_IRQ : out std_logic
  );
end entity;

architecture structural of project_uart is
  component enARdFF_2 is
    port (
      i_resetBar : in std_logic;
      i_d : in std_logic;
      i_enable : in std_logic;
      i_clock : in std_logic;
      o_q, o_qBar : out std_logic);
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

  component baudRate100Mhz is
    port (
      i_clk_100Mhz : in std_logic;
      i_resetBar : in std_logic;
      i_sel : in std_logic_vector(2 downto 0);
      o_tick1 : out std_logic;
      o_tick8 : out std_logic
    );
  end component;

  component project_uartRx is
    port (
      i_clock, i_resetBar : in std_logic;
      i_tick8 : in std_logic;
      i_RxD : in std_logic;
      i_rdrf : in std_logic;
      o_rdr : out std_logic_vector(7 downto 0);
      o_setRDRF, o_setOE, o_setFE : out std_logic
    );
  end component;

  component project_uartTx is
    port (
      i_clock, i_resetBar : in std_logic;
      i_tick1 : in std_logic;
      i_tdrLoad : in std_logic;
      i_tdrData : in std_logic_vector(7 downto 0);
      i_tdre : in std_logic;
      o_TxD : out std_logic;
      o_setTDRE : out std_logic
    );
  end component;

  component uartAddressDecoder is
    port (
      i_select : in std_logic;
      i_address : in std_logic_vector(1 downto 0);
      i_rw : in std_logic;
      i_rdr : in std_logic_vector(7 downto 0);
      i_scsr : in std_logic_vector(7 downto 0);
      i_sccr : in std_logic_vector(7 downto 0);
      o_data : out std_logic_vector(7 downto 0);
      o_tdrLoad, o_sccrLoad, o_rdrRead : out std_logic
    );
  end component;

  signal int_tick1, int_tick8 : std_logic;
  signal int_sccr, int_scsr, int_rdr : std_logic_vector(7 downto 0);
  signal int_tdrLoad, int_sccrLoad, int_rdrRead : std_logic;
  signal int_setTDRE, int_setRDRF, int_setOE, int_setFE : std_logic;

  -- SCSR flags (TDRE is stored inverted so that it is 1 after reset)
  signal int_tdrFull, int_tdre, int_rdrf, int_oe, int_fe : std_logic;
  signal int_tdrFullNext, int_rdrfNext, int_oeNext, int_feNext : std_logic;

  alias tie is int_sccr(7);
  alias rie is int_sccr(6);
begin

  sccr: register_nBit
    generic map ( bit_width => 8 )
    port map (
      i_clock => i_clock,
      i_resetLow => i_resetBar,
      i_load => int_sccrLoad,
      i_d => i_data,
      o_d => int_sccr
    );

  baud: baudRate100Mhz
    port map (
      i_clk_100Mhz => i_clock,
      i_resetBar => i_resetBar,
      i_sel => int_sccr(2 downto 0),
      o_tick1 => int_tick1,
      o_tick8 => int_tick8
    );

  rx: project_uartRx
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick8 => int_tick8,
      i_RxD => i_RxD,
      i_rdrf => int_rdrf,
      o_rdr => int_rdr,
      o_setRDRF => int_setRDRF,
      o_setOE => int_setOE,
      o_setFE => int_setFE
    );

  tx: project_uartTx
    port map (
      i_clock => i_clock,
      i_resetBar => i_resetBar,
      i_tick1 => int_tick1,
      i_tdrLoad => int_tdrLoad,
      i_tdrData => i_data,
      i_tdre => int_tdre,
      o_TxD => o_TxD,
      o_setTDRE => int_setTDRE
    );

  -- SCSR: writing TDR empties TDRE, reading RDR clears RDRF, OE and FE
  int_tdrFullNext <= int_tdrLoad or (int_tdrFull and not int_setTDRE);
  int_rdrfNext <= int_setRDRF or (int_rdrf and not int_rdrRead);
  int_oeNext <= int_setOE or (int_oe and not int_rdrRead);
  int_feNext <= int_setFE or (int_fe and not int_rdrRead);

  tdrFullFF: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_tdrFullNext, i_enable => '1',
              i_clock => i_clock, o_q => int_tdrFull, o_qBar => int_tdre);
  rdrfFF: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_rdrfNext, i_enable => '1',
              i_clock => i_clock, o_q => int_rdrf, o_qBar => open);
  oeFF: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_oeNext, i_enable => '1',
              i_clock => i_clock, o_q => int_oe, o_qBar => open);
  feFF: enARdFF_2
    port map (i_resetBar => i_resetBar, i_d => int_feNext, i_enable => '1',
              i_clock => i_clock, o_q => int_fe, o_qBar => open);

  int_scsr <= (7 => int_tdre, 6 => int_rdrf, 1 => int_oe, 0 => int_fe, others => '0');

  addrDec: uartAddressDecoder
    port map (
      i_select => i_select,
      i_address => i_address,
      i_rw => i_rw,
      i_rdr => int_rdr,
      i_scsr => int_scsr,
      i_sccr => int_sccr,
      o_data => o_data,
      o_tdrLoad => int_tdrLoad,
      o_sccrLoad => int_sccrLoad,
      o_rdrRead => int_rdrRead
    );

  -- interrupt generator (section 5.5)
  o_IRQ <= (tie and int_tdre) or (rie and (int_rdrf or int_oe));

end architecture;
