library ieee;
use ieee.std_logic_1164.all;
entity project_uart_control is
  port (
    i_clock, i_resetLow : in std_logic;

    i_trafficLightState : in std_logic_vector(3 downto 0);
    i_IRQ : in std_logic;
    io_data : inout std_logic_vector(7 downto 0);

    o_address : out std_logic_vector(1 downto 0);
    o_readWrite : out std_logic;
    
    o_select : out std_logic

  );
end entity;

architecture structural of project_uart_control is
begin
end architecture;
