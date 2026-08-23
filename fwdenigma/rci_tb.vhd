library IEEE;
use IEEE.std_logic_1164.all;

-- I/O : 04 , 19, 20, 31, 47, 62, 58, 76, 83, 95

entity rci_tb is
end rci_tb;

architecture test of rci_tb is
	component rci
		port (
		
		re3 : in std_ulogic;
		re2 : in std_ulogic;
		re1 : in std_ulogic;
		re0 : in std_ulogic;
		f3 : out std_ulogic;
		f2 : out std_ulogic;
		f1 : out std_ulogic;
		f0 : out std_ulogic
	);
	
	end component;
	
	signal re3, re2, re1, re0, f3, f2, f1, f0 : std_ulogic;
begin
	haz: rci port map (re3 => re3, re2 => re2 , re1 => re1, re0 => re0, f3 => f3 , f2 => f2, f1 => f1, f0 => f0);
	
	process begin
	
		re3 <= 'X';
		re2 <= 'X';
		re1 <= 'X';
		re0 <= 'X';	
		wait for 1 ns;

		re3 <= '0';
		re2 <= '0';
		re1 <= '0';
		re0 <= '0';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '0';
		re1 <= '0';
		re0 <= '1';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '0';
		re1 <= '1';
		re0 <= '0';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '0';
		re1 <= '1';
		re0 <= '1';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '1';
		re1 <= '0';
		re0 <= '0';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '1';
		re1 <= '0';
		re0 <= '1';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '1';
		re1 <= '1';
		re0 <= '0';
		wait for 1 ns;
		
		re3 <= '0';
		re2 <= '1';
		re1 <= '1';
		re0 <= '1';
		wait for 1 ns;
		
		re3 <= '1';
		re2 <= '0';
		re1 <= '0';
		re0 <= '0';
		wait for 1 ns;
		
		re3 <= '1';
		re2 <= '0';
		re1 <= '0';
		re0 <= '1';
		wait for 1 ns;
		
		assert false report "Reached end of test";
		wait;
		
	end process;

end test;