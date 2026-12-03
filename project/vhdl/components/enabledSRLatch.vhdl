--------------------------------------------------------------------------------
-- Title         : Enabled SR Latch
-- Project       : VHDL Synthesis Overview
-------------------------------------------------------------------------------
-- File          : enabledSRLatch.vhd
-- Author        : Rami Abielmona  <rabielmo@site.uottawa.ca>
-- Created       : 2003/05/17
-- Last modified : 2007/09/25
-------------------------------------------------------------------------------
-- Description : This file creates an enabled SR latch as defined in the VHDL
--		 Synthesis lecture.  The architecture is done at the RTL
--		 abstraction level and the implementation is done in structural
--		 VHDL.
-------------------------------------------------------------------------------
-- Modification history :
-- 2003.05.17 	R. Abielmona		Creation
-- 2004.09.22 	R. Abielmona		Ported for CEG 3550
-- 2007.09.25 	R. Abielmona		Modified copyright notice
-------------------------------------------------------------------------------
-- This file is copyright material of Rami Abielmona, Ph.D., P.Eng., Chief Research
-- Scientist at Larus Technologies.  Permission to make digital or hard copies of part
-- or all of this work for personal or classroom use is granted without fee
-- provided that copies are not made or distributed for profit or commercial
-- advantage and that copies bear this notice and the full citation of this work.
-- Prior permission is required to copy, republish, redistribute or post this work.
-- This notice is adapted from the ACM copyright notice.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY enabledSRLatch IS
	PORT(
		i_set, i_reset	: IN	STD_LOGIC;
		i_enable	: IN	STD_LOGIC;
		o_q, o_qBar	: OUT	STD_LOGIC);
END enabledSRLatch;

ARCHITECTURE behavioural OF enabledSRLatch IS
	SIGNAL int_q, int_qBar : STD_LOGIC;
BEGIN

	--  Concurrent Signal Assignment

process ( i_set, i_reset, i_enable, int_q, int_qBar) begin
  if (i_enable = '1') then
    if ( i_set = '1' and i_reset = '0') then
      int_q <= '1';
      int_qBar <= '0';
    elsif ( i_set = '0' and i_reset ='1' ) then
      int_q <= '0';
      int_qBar <= '1';
    elsif (i_set = '1' and i_reset = '1') then
    end if;
  end if;
end process;

	o_q		<=	int_q;
	o_qBar		<=	int_qBar;

END behavioural;
