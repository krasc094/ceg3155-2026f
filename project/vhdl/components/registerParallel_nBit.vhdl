-- ==== parametric register with synchronous reset 
-- deps: enARdFF_2 (given)
--
-- last modified: 2026/12/02
-- 
-- modification history:
-- 2026/12/02 Kai R | rename file + switch to enARdFF_2 from dFF_2
--
-- ==

library ieee;
use ieee.std_logic_1164.all;

entity register_nBit is
  generic ( bit_width : integer := 32 );
  port (
    i_clock, i_resetLow : in std_logic;
    i_load : in std_logic;

    i_d : in std_logic_vector(bit_width-1 downto 0);
    o_d : out std_logic_vector(bit_width-1 downto 0)
  );
end register_nBit;

architecture rtl of register_nBit is
  component enARdFF_2 IS
    PORT(
      i_resetBar	: IN	STD_LOGIC;
      i_d		: IN	STD_LOGIC;
      i_enable	: IN	STD_LOGIC;
      i_clock		: IN	STD_LOGIC;
      o_q, o_qBar	: OUT	STD_LOGIC);
  end component;

  signal int_data : std_logic_vector(bit_width-1 downto 0);
begin

  bits: for i in bit_width-1 downto 0 generate begin
    b_i : enARdFF_2
      port map (
        i_resetBar => i_resetLow,
        i_clock => i_clock,
        i_enable => i_load,
        i_d => i_d(i),
        o_q => o_d(i)
      );
  end generate;

end rtl;
