library IEEE;
use IEEE.std_logic_1164.all;

entity contador_tb is
end contador_tb;

architecture arch_contador_tb of contador_tb is
	component contador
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
	end component;
	
	signal T3, T2, T1, T0, clk, clr3, clr2, clr1, clr0, Q3, Q2, Q1, Q0 : std_ulogic;
begin
	haz: contador port map (T3 => T3, T2 => T2, T1 => T1, T0 => T0, clk => clk , clr3 => clr3, clr2 => clr2, clr1 => clr1, clr0 => clr0, Q3 => Q3, Q2 => Q2, Q1 => Q1, Q0 => Q0);
	
	process begin
	
		T3 <= 'X';
		T2 <= 'X';
		T1 <= 'X';
		T0 <= 'X';
		clk <= 'X';
		clr3 <= 'X';
		clr2 <= 'X';
		clr1 <= 'X';
		clr0 <= 'X';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '1';
		clr2 <= '1';
		clr1 <= '1';
		clr0 <= '1';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '1';
		clr2 <= '1';
		clr1 <= '1';
		clr0 <= '1';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '0';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		T3 <= (Q3 and Q0)or(Q2 and Q1 and Q0);
		T2 <= (Q1 and Q0);
		T1 <= (not Q3 and Q0);
		T0 <= '1';
		clk <= '1';
		clr3 <= '0';
		clr2 <= '0';
		clr1 <= '0';
		clr0 <= '0';
		wait for 1 ns;
		
		
		assert false report "Reached end of test";
		wait;
		
	end process;

end arch_contador_tb;