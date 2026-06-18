library IEEE;
use IEEE.std_logic_1164.all;

entity ENIGMA_tb is
end ENIGMA_tb;

architecture arch_ENIGMA_tb of ENIGMA_tb is
  component ENIGMA
    port (
      T3  : in  STD_LOGIC;
      T2  : in  STD_LOGIC;
      T1  : in  STD_LOGIC;
      T0  : in  STD_LOGIC;
      clk : in  STD_LOGIC;
      clr3: in  STD_LOGIC;
      clr2: in  STD_LOGIC;
      clr1: in  STD_LOGIC;
      clr0: in  STD_LOGIC;
      Q3  : inout STD_LOGIC;
      Q2  : inout STD_LOGIC;
      Q1  : inout STD_LOGIC;
      Q0  : inout STD_LOGIC;
      E   : in  STD_LOGIC;
      F   : in  STD_LOGIC;
      G   : in  STD_LOGIC;
      H   : in  STD_LOGIC;
      s3  : inout STD_LOGIC;
      s2  : inout STD_LOGIC;
      s1  : inout STD_LOGIC;
      s0  : inout STD_LOGIC;
      ic3 : in  STD_LOGIC;
      ic2 : in  STD_LOGIC;
      ic1 : in  STD_LOGIC;
      ic0 : in  STD_LOGIC;
      ro3 : inout STD_LOGIC;
      ro2 : inout STD_LOGIC;
      ro1 : inout STD_LOGIC;
      ro0 : inout STD_LOGIC;
      e3  : in  STD_LOGIC;
      e2  : in  STD_LOGIC;
      e1  : in  STD_LOGIC;
      e0  : in  STD_LOGIC;
      r3  : inout STD_LOGIC;
      r2  : inout STD_LOGIC;
      r1  : inout STD_LOGIC;
      r0  : inout STD_LOGIC;
      f3  : out STD_LOGIC;
      f2  : out STD_LOGIC;
      f1  : out STD_LOGIC;
      f0  : out STD_LOGIC
    );
  end component;

  signal E, F, G, H : std_logic;
  signal s3, s2, s1, s0 : std_logic;
  signal T3, T2, T1, T0 : std_logic;
  signal clk : std_logic := '0';
  signal clr3, clr2, clr1, clr0 : std_logic;
  signal Q3, Q2, Q1, Q0 : std_logic;
  signal e3, e2, e1, e0 : std_logic;
  signal r3, r2, r1, r0 : std_logic;
  signal ic3, ic2, ic1, ic0 : std_logic;
  signal ro3, ro2, ro1, ro0 : std_logic;
  signal f3, f2, f1, f0 : std_logic;

begin
  haz: ENIGMA port map (
    T3 => T3, T2 => T2, T1 => T1, T0 => T0,
    clk => clk, clr3 => clr3, clr2 => clr2, clr1 => clr1, clr0 => clr0,
    Q3 => Q3, Q2 => Q2, Q1 => Q1, Q0 => Q0,
    E => E, F => F, G => G, H => H,
    s3 => s3, s2 => s2, s1 => s1, s0 => s0,
    ic3 => ic3, ic2 => ic2, ic1 => ic1, ic0 => ic0,
    ro3 => ro3, ro2 => ro2, ro1 => ro1, ro0 => ro0,
    e3 => e3, e2 => e2, e1 => e1, e0 => e0,
    r3 => r3, r2 => r2, r1 => r1, r0 => r0,
    f3 => f3, f2 => f2, f1 => f1, f0 => f0
  );

  -- Ecuaciones de excitacion del contador BCD 0-9
  -- T3 = (Q3 & Q0) | (Q2 & Q1 & Q0)
  -- T2 = Q1 & Q0
  -- T1 = not Q3 & Q0
  -- T0 = 1
  T3 <= (Q3 and Q0) or (Q2 and Q1 and Q0);
  T2 <= (Q1 and Q0);
  T1 <= (not Q3 and Q0);
  T0 <= '1';

  -- Generador de reloj: periodo 2 ns
  clk <= not clk after 1 ns;

  process begin
    -- Estado inicial: todo a 0, contador reseteado
    E <= '0'; F <= '0'; G <= '0'; H <= '0';
    clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
    ic3 <= '0'; ic2 <= '0'; ic1 <= '0'; ic0 <= '0';
    e3  <= '0'; e2  <= '0'; e1  <= '0'; e0  <= '0';
    wait for 2 ns;

    -- Quitar reset: el contador empieza desde 0
    clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
    wait for 2 ns;

    -- Test 1: Codificar valor 3 (0011) con contador en 0
    -- Resultado esperado: f3-f0 debe ser calculado por el circuito
    E <= '0'; F <= '0'; G <= '1'; H <= '1';
    wait for 2 ns;

    -- Test 2: Codificar valor 5 (0101) con contador en 1 (tras 1 ciclo de reloj)
    E <= '0'; F <= '1'; G <= '0'; H <= '1';
    wait for 2 ns;

    -- Test 3: Codificar valor 8 (1000) con contador en 2
    E <= '1'; F <= '0'; G <= '0'; H <= '0';
    wait for 2 ns;

    -- Test 4: Codificar valor 0 (0000) con contador en 3
    E <= '0'; F <= '0'; G <= '0'; H <= '0';
    wait for 2 ns;

    -- Test 5: Resetear contador, codificar valor 9 (1001)
    clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
    wait for 1 ns;
    clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
    E <= '1'; F <= '0'; G <= '0'; H <= '1';
    wait for 2 ns;

    -- Test 6: Codificar valor 3 (0011) con contador en 1
    E <= '0'; F <= '0'; G <= '1'; H <= '1';
    wait for 2 ns;

    assert false report "Fin de la simulacion. Ver enigma.vcd con Surfer o GTKWave."
      severity note;
    wait;
  end process;
end arch_ENIGMA_tb;
