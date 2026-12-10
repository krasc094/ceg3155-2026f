library ieee;
use ieee.std_logic_1164.all;

entity uartAddressDecoder is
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
end entity;

architecture rtl of uartAddressDecoder is

  component mux8_nBit is
  generic (bit_width : integer := 8);
  port (
    i_1, i_2, i_3, i_4,
    i_5, i_6, i_7, i_8 : in std_logic_vector(bit_width-1 downto 0);
    sel : in std_logic_vector(2 downto 0);
    o : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

  component decoder8_1bit is
    port (
      sel : in std_logic_vector(2 downto 0);
      o_1, o_2, o_3, o_4, 
      o_5, o_6, o_7, o_8 : out std_logic
    );
  end component;

  component decoder8_nBit is
    generic (bit_width : integer := 8);
    port (
      sel : in std_logic_vector(2 downto 0);
      i_d : in std_logic_vector(bit_width-1 downto 0);
      o_1, o_2, o_3, o_4, 
      o_5, o_6, o_7, o_8 : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  signal int_sel : std_logic_vector(2 downto 0) := (others => '0');
  signal int_from, int_en: std_logic_vector(7 downto 0) := (others => '0');
begin

  -- address decoder:
  -- 000 bus to tdr
  -- 001 rdr to bus
  -- 010 z to bus
  -- 011 scsr to bus

  -- 1x0 bus to sccr
  -- 1x1 sccr to bus

int_sel <= ( 2 downto 1 => i_address, 0 => i_readWrite);
enDec: decoder8_1bit
  port map(
    sel => int_sel,
    o_1 => o_tdrLoad,
    o_5 => o_sccrLoad,
    o_7 => o_sccrLoad
);

muxIn: mux8_nBit
  generic map( bit_width => 8)
  port map(
    i_1 => i_data,
    i_2 => i_rdrIn,
    i_3 => "00000000",
    i_4 => i_scsrIn,
    i_5 => i_data, 
    i_6 => i_sccrIn,
    i_7 => i_data,
    i_8 => i_sccrIn,
    sel => int_sel,
    o => int_from
);

decOut: decoder8_nBit
 generic map( bit_width => 8)
 port map(
    sel => int_sel,
    i_d => int_from,

    o_1 => o_tdrOut,
    o_2 => o_data,
    o_3 => o_data,
    o_4 => o_data,
    o_5 => o_sccrOut,
    o_6 => o_data,
    o_7 => o_sccrOut,
    o_8 => o_data
);
end architecture;
