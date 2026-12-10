library ieee;
use ieee.std_logic_1164.all;
entity project_uart_control is
  port (
    i_clock, i_resetLow : in std_logic;
    i_trafficLight : in std_logic_vector(5 downto 0);
    i_trafficLightState : in std_logic_vector(3 downto 0);
    i_IRQ : in std_logic;
    io_data : inout std_logic_vector(7 downto 0);
    o_address : out std_logic_vector(1 downto 0);
    o_readWrite : out std_logic;
    o_select : out std_logic
  );
end entity;

architecture structural of project_uart_control is
  component enARdFF_2 IS
    PORT(
      i_resetBar	: IN	STD_LOGIC;
      i_d		: IN	STD_LOGIC;
      i_enable	: IN	STD_LOGIC;
      i_clock		: IN	STD_LOGIC;
      o_q, o_qBar	: OUT	STD_LOGIC);
  end component;

  component binaryCounter_nBit is
  generic ( bit_width : integer := 16 ) ;
    port(
      i_clock : in std_logic; 
      i_enable : in std_logic;
      i_resetLow : in std_logic;
      o_count : out std_logic_vector(bit_width-1 downto 0)
    );
  end component;

  component comparator_nbit is
    generic (bit_width : integer := 4);
    port (
      i_a, i_b : in  std_logic_vector(bit_width-1 downto 0);
      o_gt     : out std_logic;
      o_lt     : out std_logic;   
      o_gteq   : out std_logic    
    );
  end component;

  component mux2_nBit is
  generic (bit_width : integer := 8);
  port (
    i_1, i_2 : in std_logic_vector(bit_width-1 downto 0);
    sel : in std_logic;
    o : out std_logic_vector(bit_width-1 downto 0)
  );
  end component ;

component mux4_nBit is
  generic (bit_width : integer := 8);
  port (
    i_1, i_2, i_3, i_4 : in std_logic_vector(bit_width-1 downto 0);
    sel : in std_logic_vector(1 downto 0);
    o : out std_logic_vector(bit_width-1 downto 0)
  );
end component;

  component mux8_nBit is
  generic (bit_width : integer := 8);
  port (
    i_1, i_2, i_3, i_4,
    i_5, i_6, i_7, i_8 : in std_logic_vector(bit_width-1 downto 0);
    sel : in std_logic_vector(2 downto 0);
    o : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;

  component enable_nBit is
    generic (bit_width : integer := 8);
    port (
      i_d : in std_logic_vector(bit_width-1 downto 0);
      i_enable : in std_logic;
      o_d : out std_logic_vector(bit_width-1 downto 0)
  );
  end component;
  
  signal int_state, int_stateNext : std_logic_vector(5 downto 0) := (others => '0');
  signal int_trafficLastState, int_tlStatePrint: std_logic_vector(3 downto 0) := (others => '0');

  alias s0 is int_state(0);
  alias s1 is int_state(1);
  alias s2 is int_state(2);
  alias s3 is int_state(3);
  alias s4 is int_state(4);
  alias s5 is int_state(5);

  alias s0_next is int_stateNext(0);
  alias s1_next is int_stateNext(1);
  alias s2_next is int_stateNext(2);
  alias s3_next is int_stateNext(3);
  alias s4_next is int_stateNext(4);
  alias s5_next is int_stateNext(5);
  
  signal int_tlStateChanged : std_logic := '0';

  signal int_enBitCount : std_logic;
  signal int_clearBitCountLow: std_logic;
  signal int_bitCount: std_logic_vector(2 downto 0);
  signal int_countAtLeast6: std_logic;

  signal int_tdre : std_logic;
  signal int_rdrf : std_logic;
  signal int_address : std_logic_vector(2 downto 0);
  signal int_data: std_logic_vector(7 downto 0);

  signal 
    int_char1, int_char2, int_char3,
    int_char4, int_char5, int_char6 : std_logic_vector(7 downto 0);

  signal int_selChar2, int_selChar5: std_logic_vector(1 downto 0);

  signal int_writeChar : std_logic_vector(7 downto 0);
begin
  
  state: for i in int_state'range generate
    s_i: enARdFF_2
      port map(
         i_resetBar => i_resetLow,
         i_d => int_stateNext(i),
         i_enable => '1',
         i_clock => i_clock,
         o_q => int_state(i)
     ); 
  end generate;

  bitCounter : binaryCounter_nBit
    generic map( bit_width => 3 )
    port map(
      i_clock => i_clock,
      i_enable => int_enBitCount,
      i_resetLow => int_clearBitCountLow,
      o_count => int_bitCount
    );

  gteq6: comparator_nbit
    generic map( bit_width => 3 )
    port map(
      i_a => int_bitCount,
      i_b => "110",
      o_gteq => int_countAtLeast6
  );
    
  -- s0 saving
  -- s1 checking
  -- s2 init for transfer
  -- s3 waiting for tdre
  -- s4 load tdr
  -- s5 reading


  

  s0_next <= (s1 and not int_rdrf) or (s4 and int_countAtLeast6) or s5;
  s1_next <= (s0 and not int_rdrf);
  s2_next <= (s1 and int_tlStateChanged);
  s3_next <= (s2) or (s3 and not int_tdre) or (s4 and not int_countAtLeast6);
  s4_next <= (s3 and int_tdre);
  s5_next <= ((s0 or s1) and int_rdrf);

  o_address(1) <= not(s0) or not(s1) or not(s2) or not(s3) or not(s4) or not(s5);
  o_address(0) <= s0 or s1 or s2 or s3 or not(s4) or not(s5);
  o_readWrite <= s0 or s1 or not(s2) or s3 or not(s4) or s5;

  int_clearBitCountLow <= i_resetLow and not (s2); 
  int_enBitCount <= s4;
  int_tdre <= (s2);

  tlLastState: for i in i_trafficLightState'range generate
    s_i: enARdFF_2
      port map(
         i_resetBar => i_resetLow,
         i_d => i_trafficLightState(i),
         i_enable => s1,
         i_clock => i_clock,
         o_q => int_trafficLastState(i)
   ); 
  end generate;

  int_tlStateChanged <= not (
  (int_trafficLastState (3) and i_trafficLightState(3)) and
  (int_trafficLastState (2) and i_trafficLightState(2)) and
  (int_trafficLastState (1) and i_trafficLightState(1)) and
  (int_trafficLastState (0) and i_trafficLightState(0)));
  

  int_selChar2 <= (
  1 => int_tlStatePrint(1), --My
  0 => int_tlStatePrint(0) -- Mg
);
  selChar2: mux4_nBit
   generic map( bit_width => 8)
   port map(
      i_1 => "01110010", --r
      i_2 => "01100111", -- g
      i_3 => "01111001", -- y
      i_4 => "00000001",
      sel => int_selChar2,
      o => int_char2
  );

  int_selChar5 <= (
  1 => int_tlStatePrint(3), --Sy
  0 => int_tlStatePrint(2) --Sg
);
  selChar5: mux4_nBit
   generic map( bit_width => 8)
   port map(
      i_1 => "01110010", --r
      i_2 => "01100111", -- g
      i_3 => "01111001", -- y
      i_4 => "00000001",
      sel => int_selChar5,
      o => int_char5
  );

  muxWrite: mux8_nBit
    generic map( bit_width => 8)
    port map(
      i_1 => "01001101", -- M
      i_2 => int_char2,
      i_3 => "01011111", -- _
      i_4 => "01010011", -- S
      i_5 => int_char5,
      i_6 => "00001101", -- \n
      i_7 => "00000000",
      i_8 => "00000000",
      sel => int_bitCount,
      o => int_writeChar
  );

  muxDataIn: mux8_nBit
    generic map( bit_width => 8)
    port map(
      i_1 => int_writeChar,
      i_2 => "00000000",
      i_3 => "00000000",
      i_4 => "00000000",
      i_5 => "00000000",
      i_6 => "00000000",
      i_7 => "00000000",
      i_8 => "00000000",
      sel => int_bitCount,
      o => int_data
  );
  

  io_data <= int_data;
  

  -- poll
  -- preparing
  -- write
  

  -- M
  -- S
  -- _
  -- y
  -- g
  -- r
  -- \n

  


  -- o_address <= 
  -- 011 when s2

  -- address decoder:
  -- 000 bus to tdr (LOAD TDR)
  -- 001 rdr to bus (READ RDR)
  -- 010 z to bus (OPEN)
  -- 011 scsr to bus (READ STATUS SIGNALS)

  -- 100 bus to sccr (RESET TX INTERRUPT)
  -- 110 bus to sccr (RESET RX INTERRUPT)
  -- 101 sccr to bus (SET TX INTERRUPT)
  -- 111  sccr to bus (SET RX INTERRUPT) 
  

end architecture;
