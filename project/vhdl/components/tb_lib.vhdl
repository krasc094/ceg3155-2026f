library ieee;
use ieee.std_logic_1164.all;

package tb_lib is
  procedure clock_procedure (
    signal clock : inout std_logic;
    signal sim_end : boolean;
    constant period : time
  );

  procedure send_stream(
    i_stream : in std_logic_vector;
    i_period : time;
    signal o_serial : inout std_logic
  );

  procedure check_stream(
    v_check : in std_logic_vector;
    signal i_serial : std_logic;
    constant i_period : time;
    signal o_debug : out std_logic
  );
  
  function vec_to_str(v : std_logic_vector) return string;
end package;

package body tb_lib is
  procedure send_stream(
    i_stream : in std_logic_vector;
    i_period : time;
    signal o_serial : inout std_logic
  ) is begin
    -- https://electronics.stackexchange.com/questions/293747/when-is-the-length-of-this-std-logic-vector-defined
    send : for i in i_stream'range loop
      o_serial <= i_stream(i); 
      wait for i_period;
    end loop;
  end procedure;

  procedure clock_procedure (
    signal clock : inout std_logic;
    signal sim_end : boolean;
    constant period : time
  ) is begin 
    while not sim_end loop
      clock <= '0'; 
      wait for period / 2;
      clock <= '1'; 
      wait for period / 2;
    end loop;
    wait;
  end procedure;

  procedure check_stream(
    v_check : in std_logic_vector;
    signal i_serial : std_logic;
    constant i_period : time;
    signal o_debug : out std_logic
) is begin
chk : for i in v_check'reverse_range loop
  o_debug <= v_check(i);
  wait for i_period / 2;
  assert i_serial = v_check(i) report "bit should be "&to_string(v_check(i));
  wait for i_period / 2;
end loop;
end procedure;

  function vec_to_str(v : std_logic_vector) return string is
    variable s : string(1 to v'length);
    variable k : integer := 1;
  begin
    for i in v'range loop
      if v(i) = '1' 
        then s(k) := '1'; 
      elsif v(i) = '0'
        then s(k) := '0';
      else 
        s(k) := 'X'; 
      end if;  
      k := k + 1;
    end loop;
    return s;
  end function;
end package body;
