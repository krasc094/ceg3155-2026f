library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator_nbit is
    generic (bit_width : integer := 4);
    port (
        i_a, i_b : in  std_logic_vector(bit_width-1 downto 0);
        o_gt     : out std_logic;
        o_lt     : out std_logic;   
        o_gteq   : out std_logic    
    );
end entity;

architecture structural of comparator_nBit is
  component oneBitComparator is
    port(
        i_GTPrevious, i_LTPrevious : in	std_logic;
        i_Ai, i_Bi : in	std_logic;
        o_GT, o_LT : out std_logic
    );
  end component;
    
    signal gt, lt: std_logic_vector(bit_width downto 0) := (others => '0');
begin

  gt(bit_width-1) <= '0';
  lt(bit_width-1) <= '0';

  o_gt   <= gt(0);
  o_lt   <= lt(0);
  o_gteq <= not lt(0);

  c_i : for i in bit_width-1 downto 0 generate
  begin 
  comp_i : oneBitComparator
    port map(
      i_GTPrevious => gt(i+1),
      i_LTPrevious => lt(i+1),
      i_Ai => i_a(i),
      i_Bi => i_b(i),
      o_GT => gt(i),
      o_LT => lt(i)
    );
  end generate;

end architecture structural;
