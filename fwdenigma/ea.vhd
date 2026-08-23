library ieee;
use IEEE.std_logic_1164.all;

entity ea is
	port (
		
		A : in std_ulogic;
		B : in std_ulogic;
		C : in std_ulogic;
		D : in std_ulogic;
		E : in std_ulogic;
		F : in std_ulogic;
		G : in std_ulogic;
		H : in std_ulogic;
		s3 : out std_ulogic;
		s2 : out std_ulogic;
		s1 : out std_ulogic;
		s0 : out std_ulogic
	);
end ea;

architecture ea_arch of ea is
	begin
		s3 <= (not A and not B and not C and not D and E and not F and not G)or(not A and not B and not C and E and not F and not G and not H)or(not A and not B and C and not D and not E and F and G)or(not A and not B and C and E and F and G and not H)or(not A and B and not C and not D and not E and F and not G)or(not A and B and not C and not E and F and not G and not H)or(not A and B and C and not D and not F and G)or(not A and B and C and not E and not F and G and not H)or(A and not B and not C and not D and not E and not F and not G)or(A and not B and not C and not E and not F and not G and not H)or(not A and not B and not C and D and not E and F and G and H)or(not A and not B and C and D and not E and F and not G and H)or(not A and B and not C and D and not E and not F and G and H)or(not A and B and C and D and E and not F and not G and H)or(A and not B and not C and D and E and not F and not G and H);
		s2 <= (not A and B and not D and not F and not G )or(not A and not B and not C and not D and not E and F)or(not A and not B and not D and not E and F and not G)or(not A and not B and not C and not E and F and not H)or(not A and not B and not E and F and not G and not H)or(not A and not B and C and not E and not F and G)or(not A and B and not C and not D and not E and not F)or(not A and B and not C and not D and not F and not H)or(not A and B and E and not F and not G and H)or(not A and B and C and not F and not G and not H)or(A and not B and not C and not E and F and G)or(not A and not B and D and not E and not F and G and H)or(not B and not C and D and not E and F and not G and H)or(not A and not B and C and D and not E and not F and H)or(A and not B and not B and not C and not D and E and not F and not G)or(A and not B and not C and E and not F and not G and not H)or(not A and B and C and D and not E and F and G and H);
		s1 <= (a and not d and e)or(a and e and not h)or(c and d and e and h)or(b and not c and not d and e)or(b and not c and e and not h)or(a and not d and f and not g)or(a and f and not g and not h)or(a and d and g and h)or(not a and not b and not c and not d and g)or(not a and not c and not d and not f and g)or(not a and not b and not c and g and not h)or(not a and not c and not f and g and not h)or(not b and c and not d and not e and not g)or(c and not d and not e and not f and not g)or(not b and c and not e and not g and not h)or(c and not e and not f and not g and not h)or(b and c and not d and f and g)or(b and c and f and g and not h)or(not b and c and d and not f and g and h)or(b and not c and d and f and g and h)or(b and c and d and f and not g and h)or(not a and not b and not c and d and not e and not g and h)or(not a and not c and d and not e and not f and not g and h);
		s0 <= (not A and not D and not E and H)or(not A and D and not E and not H)or(not B and not C and not D and not E and H)or(not A and not D and not F and not G and H)or(not B and not C and D and not E and not H)or(not A and D and not F and not G and not H)or(not B and not C and not D and not F and not G and H)or(not B and not C and D and not F and not G and not H);

	end ea_arch;