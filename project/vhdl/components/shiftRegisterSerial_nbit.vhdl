-- ==== parametric shift register with serial in
-- made by Kai R for ceg3155
-- deps: enARdFF_2 (given)
-- synchronous simultaneous shift+load
-- serial in only
-- asynchronous reset
-- 
-- last modified: 2026/12/02
-- ==== modification history:
-- 2026/12/02 Kai R | added history
-- ====
library ieee;
use ieee.std_logic_1164.all;

entity shiftRegisterSerial is
  generic ( bit_width : integer := 4);
  port (
    i_clock, i_resetLow : in std_logic;
    i_shift : in std_logic;
    i_d : in std_logic;
    o_d : out std_logic_vector(bit_width-1 downto 0)
);
end shiftRegisterSerial;

architecture structural of shiftRegisterSerial is

component enARdff_2 is
	port(
		i_resetbar	: in	std_logic;
		i_d		: in	std_logic;
		i_enable	: in	std_logic;
		i_clock		: in	std_logic;
		o_q, o_qbar	: out	std_logic);
end component;

  signal int_d : std_logic_vector(bit_width downto 0);

begin

  int_d(bit_width) <= i_d;
  o_d <= int_d(bit_width-1 downto 0);

  bits: for i in bit_width-1 downto 0 generate begin
    b_i: enARdFF_2
      port map (
        i_resetBar => i_resetLow,
        i_d => int_d(i+1),
        i_enable => i_shift,
        i_clock => i_clock,
        o_q => int_d(i)
      );
  end generate;
end architecture;
