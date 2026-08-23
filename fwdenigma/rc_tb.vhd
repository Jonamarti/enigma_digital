library IEEE;
use IEEE.std_logic_1164.all;

-- I/O : 02 , 13, 26, 38, 40, 59, 67, 74, 85, 91.

entity rc_tb is
end rc_tb;

architecture test of rc_tb is
	component rc
		port (
		-- 
		ic3 : in std_ulogic;
		ic2 : in std_ulogic;
		ic1 : in std_ulogic;
		ic0 : in std_ulogic;
		ro3 : out std_ulogic;
		ro2 : out std_ulogic;
		ro1 : out std_ulogic;
		ro0 : out std_ulogic
		
	);
	end component;
	
	signal ic3, ic2, ic1, ic0, ro3, ro2, ro1, ro0 : std_ulogic;
begin
	haz: rc port map (ic3 => ic3, ic2 => ic2 , ic1 => ic1, ic0 => ic0, ro3 => ro3 , ro2 => ro2, ro1 => ro1, ro0 => ro0);
	
	process begin
	
		ic3 <= 'X';
		ic2 <= 'X';
		ic1 <= 'X';
		ic0 <= 'X';	
		wait for 1 ns;

		ic3 <= '0';
		ic2 <= '0';
		ic1 <= '0';
		ic0 <= '0';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '0';
		ic1 <= '0';
		ic0 <= '1';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '0';
		ic1 <= '1';
		ic0 <= '0';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '0';
		ic1 <= '1';
		ic0 <= '1';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '1';
		ic1 <= '0';
		ic0 <= '0';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '1';
		ic1 <= '0';
		ic0 <= '1';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '1';
		ic1 <= '1';
		ic0 <= '0';
		wait for 1 ns;
		
		ic3 <= '0';
		ic2 <= '1';
		ic1 <= '1';
		ic0 <= '1';
		wait for 1 ns;
		
		ic3 <= '1';
		ic2 <= '0';
		ic1 <= '0';
		ic0 <= '0';
		wait for 1 ns;
		
		ic3 <= '1';
		ic2 <= '0';
		ic1 <= '0';
		ic0 <= '1';
		wait for 1 ns;
		
		assert false report "Reached end of test";
		wait;
		
	end process;

end test;