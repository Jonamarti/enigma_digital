library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity contador is
	port 
		(
		T3 : in STD_LOGIC;
		T2 : in STD_LOGIC;
		T1 : in STD_LOGIC;
		T0 : in STD_LOGIC;
		clk : in STD_LOGIC;
		clr3 : in STD_LOGIC;
		clr2 : in STD_LOGIC;
		clr1 : in STD_LOGIC;
		clr0 : in STD_LOGIC;
		Q3 : inout STD_LOGIC;
		Q2 : inout STD_LOGIC;
		Q1 : inout STD_LOGIC;
		Q0 : inout STD_LOGIC
		);
end contador;

architecture arch_contador of contador is
	signal tmp3, tmp2, tmp1, tmp0 : std_logic;
	
begin
	process (clk, clr3)
	begin 
		if clr3='1' then
			tmp3<='0';
		elsif (clk'event and clk='1') then
			if T3='0' then
				tmp3<=tmp3;
			elsif T3='1' then
				tmp3<= not tmp3;
			end if;
		end if;
	end process;
	Q3 <= tmp3;
	
	process (clk, clr2)
	begin 
		if clr2='1' then
			tmp2<='0';
		elsif (clk'event and clk='1') then
			if T2='0' then
				tmp2<=tmp2;
			elsif T2='1' then
				tmp2<= not tmp2;
			end if;
		end if;
	end process;
	Q2 <= tmp2;
	

	process (clk, clr1)
	begin 
		if clr1='1' then
			tmp1<='0';
		elsif (clk'event and clk='1') then
			if T1='0' then
				tmp1<=tmp1;
			elsif T1='1' then
				tmp1<= not tmp1;
			end if;
		end if;
	end process;
	Q1 <= tmp1;
	
	process (clk, clr0)
	begin 
		if clr0='1' then
			tmp0<='0';
		elsif (clk'event and clk='1') then
			if T0='0' then
				tmp0<=tmp0;
			elsif T0='1' then
				tmp0<= not tmp0;
			end if;
		end if;
	end process;
	Q0 <= tmp0;
	
end arch_contador;