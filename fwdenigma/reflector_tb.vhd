library IEEE;
use IEEE.std_logic_1164.all;

entity reflector_tb is
end reflector_tb;

architecture test of reflector_tb is
	component reflector
		port (
		-- 
		e3 : in std_ulogic;
		e2 : in std_ulogic;
		e1 : in std_ulogic;
		e0 : in std_ulogic;
		r3 : out std_ulogic;
		r2 : out std_ulogic;
		r1 : out std_ulogic;
		r0 : out std_ulogic
		
	);
	end component;
	
	signal e3, e2, e1, e0, r3, r2, r1, r0 : std_ulogic;
begin
	haz: reflector port map (e3 => e3, e2 => e2 , e1 => e1, e0 => e0, r3 => r3 , r2 => r2, r1 => r1, r0 => r0);
	
	process begin
	
		e3 <= 'X';
		e2 <= 'X';
		e1 <= 'X';
		e0 <= 'X';	
		wait for 1 ns;

		e3 <= '0';
		e2 <= '0';
		e1 <= '0';
		e0 <= '0';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '0';
		e1 <= '0';
		e0 <= '1';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '0';
		e1 <= '1';
		e0 <= '0';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '0';
		e1 <= '1';
		e0 <= '1';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '1';
		e1 <= '0';
		e0 <= '0';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '1';
		e1 <= '0';
		e0 <= '1';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '1';
		e1 <= '1';
		e0 <= '0';
		wait for 1 ns;
		
		e3 <= '0';
		e2 <= '1';
		e1 <= '1';
		e0 <= '1';
		wait for 1 ns;
		
		e3 <= '1';
		e2 <= '0';
		e1 <= '0';
		e0 <= '0';
		wait for 1 ns;
		
		e3 <= '1';
		e2 <= '0';
		e1 <= '0';
		e0 <= '1';
		wait for 1 ns;
		
		assert false report "Reached end of test";
		wait;
		
	end process;

end test;