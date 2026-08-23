library ieee;
use IEEE.std_logic_1164.all;

-- I/O : 04 , 19, 20, 31, 47, 62, 58, 76, 83, 95
entity rci is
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
end rci;

architecture rci_arch of rci is
	begin
		f3 <= (not re3 and not re1 and re0);
		f2 <= (not re3 and not re1 and not re0)or(re2 and re1 and re0)or(re3 and re0);
		f1 <= (re2 and not re0)or(re2 and re1)or(re3 and not re0);
		f0 <= (not re2 and re0)or(re3)or(re2 and not re1 and not re0);
		
	end rci_arch;