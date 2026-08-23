library ieee;
use IEEE.std_logic_1164.all;

-- I/O : 02 , 13, 26, 38, 40, 59, 67, 74, 85, 91.
entity rc is
	port (
		
		ic3 : in std_ulogic;
		ic2 : in std_ulogic;
		ic1 : in std_ulogic;
		ic0 : in std_ulogic;
		ro3 : out std_ulogic;
		ro2 : out std_ulogic;
		ro1 : out std_ulogic;
		ro0 : out std_ulogic
	);
end rc;

architecture rc_arch of rc is
	begin
		ro3 <= (ic2 and not ic1 and ic0)or(not ic2 and ic1 and ic0);
		ro2 <= (ic1 and not ic0)or(ic2 and ic1)or(ic3 and not ic1 and not ic0);
		ro1 <= (not ic3 and not ic2 and not ic1)or(ic1 and not ic0);
		ro0 <= (not ic1 and ic0)or(ic2 and ic1 and not ic0)or(ic3 and not ic2);
		
	end rc_arch;