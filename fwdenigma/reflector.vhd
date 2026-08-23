library ieee;
use IEEE.std_logic_1164.all;

-- I/O : 09 , 18, 27, 36, 45, 54, 63, 72, 81, 90.
entity reflector is
	port (
		
		e3 : in std_ulogic;
		e2 : in std_ulogic;
		e1 : in std_ulogic;
		e0 : in std_ulogic;
		r3 : out std_ulogic;
		r2 : out std_ulogic;
		r1 : out std_ulogic;
		r0 : out std_ulogic
	);
end reflector;

architecture reflector_arch of reflector is
	begin
		r3 <= (not e3 and not e2 and not e1);
		r2 <= (not e3 and not e2 and e1)or(not e3 and e2 and not e1);
		r1 <= (not e3 and e1);
		r0 <= (not e3 and not e0)or(not e2 and not e1 and not e0);
		
	end reflector_arch;