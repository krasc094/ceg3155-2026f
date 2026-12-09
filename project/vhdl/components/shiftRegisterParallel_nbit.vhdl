-- ==== parametric shift register with parallel in
-- made by Kai R for ceg3155
-- deps: enARdFF_2 (given), mux4_1bit (made by Kai R)
-- synchronous shift and load
-- asynchronous reset
-- 
-- last modified: 2026/12/02
-- ==== modification history:
-- 2026/11/25 Kai R | added history and changed custom dff to enARdFF_2
-- 2026/12/02 Kai R | renamed i_reset_low to i_resetLow, added notes
-- ====

-- notes: 
-- serial in can be used by routing data into shiftExtension and shifting
-- shiftL and shiftR at the same time loads the register from parallel in
-- load takes priority over shift, cannot shift and load at the same time


library ieee;
use ieee.std_logic_1164.all;

entity shiftRegister is
  generic ( bit_width : integer := 4 );
  port ( 
  i_clock, i_resetLow : in std_logic;
  i_load, i_shiftL, i_shiftR : in std_logic;
  i_shiftExtension : in std_logic;

  i_d : in std_logic_vector(bit_width-1 downto 0);
  o_q : out std_logic_vector(bit_width-1 downto 0)
);
end shiftRegister;

architecture structural of shiftRegister is  
  signal int_d, int_q: std_logic_vector(bit_width-1 downto 0) := (others => '0');
  signal int_sel : std_logic_vector(1 downto 0) := (others => '0');
 
  component enARdFF_2 is
      port(
        i_resetBar	: in	std_logic;
        i_d		: in	std_logic;
        i_enable	: in	std_logic;
        i_clock		: in	std_logic;
        o_q, o_qBar	: out	std_logic);
  end component;

  component mux4_1bit is
    port (
      a, b, c, d : in std_logic;
      sel : in std_logic_vector(1 downto 0);
      o : out std_logic
    ); 
  end component;
begin
 
  o_q <= int_q;  
 
  -- == MUXES have to seperate out LSB and MSB to add optional shift extension
  -- LOAD takes priority over shift
  int_sel(1) <= i_shiftL or i_load;
  int_sel(0) <= i_shiftR or i_load;

  muxes: for i in bit_width-2 downto 1 generate
  begin
    mux_i : mux4_1bit 
    port map (
      a => int_q(i), -- hold
      b => int_q(i+1), -- shift L
      c => int_q(i-1), -- shift R
      d => i_d(i), -- load 
      sel => int_sel,
      o => int_d(i)
    );

  end generate;
  
  -- rightmost
  mux_lsb: mux4_1bit
  port map (
    a => int_q(0),
    b => int_q(1),
    c => i_shiftExtension,
    d => i_d(0), 
    sel => int_sel,
    o => int_d(0)
  );
  
  -- leftmost
  mux_msb: mux4_1bit
  port map (
    a => int_q(bit_width-1),
    b => i_shiftExtension,
    c => int_q(bit_width-2),
    d => i_d(bit_width-1), 
    sel => int_sel,
    o => int_d(bit_width-1)
  );

  bits: for i in bit_width-1 downto 0 generate
  begin
    b_i : enARdFF_2
    port map (
      i_clock => i_clock,
      i_enable => '1',
      i_resetBar => i_resetLow,
      i_d => int_d(i),
      o_q => int_q(i)
    );
  end generate;

end structural;
