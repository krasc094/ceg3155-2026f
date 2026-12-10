library ieee;
use ieee.std_logic_1164.all;

-- address decoder (table 3 of the manual)
--   ADDR  R/W   action
--   00    1     bus <- RDR   (clears RDRF, OE, FE)
--   00    0     TDR <- bus
--   01    1     bus <- SCSR
--   01    0     bus <- Z (here: 0, no tri-state inside the FPGA)
--   1d    1     bus <- SCCR
--   1d    0     SCCR <- bus
entity uartAddressDecoder is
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
end entity;

architecture structural of uartAddressDecoder is
  component mux8_nBit is
    generic (bit_width : integer := 8);
    port (
      i_1, i_2, i_3, i_4,
      i_5, i_6, i_7, i_8 : in std_logic_vector(bit_width-1 downto 0);
      sel : in std_logic_vector(2 downto 0);
      o : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  constant ZERO : std_logic_vector(7 downto 0) := (others => '0');
  signal int_sel : std_logic_vector(2 downto 0);
  signal int_read : std_logic_vector(7 downto 0);
  alias a1 is i_address(1);
  alias a0 is i_address(0);
begin
  int_sel <= a1 & a0 & i_rw;

  readMux : mux8_nBit
    generic map (bit_width => 8)
    port map (
      i_1 => ZERO,      -- 000 write TDR
      i_2 => i_rdr,     -- 001 read RDR
      i_3 => ZERO,      -- 010 Z
      i_4 => i_scsr,    -- 011 read SCSR
      i_5 => ZERO,      -- 100 write SCCR
      i_6 => i_sccr,    -- 101 read SCCR
      i_7 => ZERO,      -- 110 write SCCR
      i_8 => i_sccr,    -- 111 read SCCR
      sel => int_sel,
      o => int_read
    );

  bus_bits : for i in 7 downto 0 generate
    o_data(i) <= int_read(i) and i_select;
  end generate;

  o_tdrLoad  <= i_select and (not a1) and (not a0) and (not i_rw);
  o_rdrRead  <= i_select and (not a1) and (not a0) and i_rw;
  o_sccrLoad <= i_select and a1 and (not i_rw);
end architecture;
