library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ENIGMA is
port (
  -- Entradas del mensaje a codificar (E=MSB, H=LSB)
  -- Contador: entradas T de los flip-flops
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

  -- Mensaje de entrada (4 bits, BCD: 0-9)
  E   : in  STD_LOGIC;
  F   : in  STD_LOGIC;
  G   : in  STD_LOGIC;
  H   : in  STD_LOGIC;
  s3  : inout STD_LOGIC;
  s2  : inout STD_LOGIC;
  s1  : inout STD_LOGIC;
  s0  : inout STD_LOGIC;

  -- Cableado interno rotor (no usados internamente, expuestos para testeo)
  ic3 : in  STD_LOGIC;
  ic2 : in  STD_LOGIC;
  ic1 : in  STD_LOGIC;
  ic0 : in  STD_LOGIC;
  ro3 : inout STD_LOGIC;
  ro2 : inout STD_LOGIC;
  ro1 : inout STD_LOGIC;
  ro0 : inout STD_LOGIC;

  -- Reflector (entradas no usadas internamente, expuestas para testeo)
  e3  : in  STD_LOGIC;
  e2  : in  STD_LOGIC;
  e1  : in  STD_LOGIC;
  e0  : in  STD_LOGIC;
  r3  : inout STD_LOGIC;
  r2  : inout STD_LOGIC;
  r1  : inout STD_LOGIC;
  r0  : inout STD_LOGIC;

  -- Cableado interno inverso rotor (salida final cifrada)
  f3  : out STD_LOGIC;
  f2  : out STD_LOGIC;
  f1  : out STD_LOGIC;
  f0  : out STD_LOGIC
);
end ENIGMA;

architecture arch_ENIGMA of ENIGMA is
  signal tmp3, tmp2, tmp1, tmp0 : std_logic;
begin

  -- Flip-flop T para Q3 (MSB del contador)
  process (clk, clr3)
  begin
    if clr3 = '1' then
      tmp3 <= '0';
    elsif (clk'event and clk = '1') then
      if T3 = '0' then
        tmp3 <= tmp3;
      elsif T3 = '1' then
        tmp3 <= not tmp3;
      end if;
    end if;
  end process;
  Q3 <= tmp3;

  -- Flip-flop T para Q2
  process (clk, clr2)
  begin
    if clr2 = '1' then
      tmp2 <= '0';
    elsif (clk'event and clk = '1') then
      if T2 = '0' then
        tmp2 <= tmp2;
      elsif T2 = '1' then
        tmp2 <= not tmp2;
      end if;
    end if;
  end process;
  Q2 <= tmp2;

  -- Flip-flop T para Q1
  process (clk, clr1)
  begin
    if clr1 = '1' then
      tmp1 <= '0';
    elsif (clk'event and clk = '1') then
      if T1 = '0' then
        tmp1 <= tmp1;
      elsif T1 = '1' then
        tmp1 <= not tmp1;
      end if;
    end if;
  end process;
  Q1 <= tmp1;

  -- Flip-flop T para Q0 (LSB del contador)
  process (clk, clr0)
  begin
    if clr0 = '1' then
      tmp0 <= '0';
    elsif (clk'event and clk = '1') then
      if T0 = '0' then
        tmp0 <= tmp0;
      elsif T0 = '1' then
        tmp0 <= not tmp0;
      end if;
    end if;
  end process;
  Q0 <= tmp0;

  -- Sumador base 10: (Q + input) mod 10
  -- Si la suma supera 9 se resta 10
  s3 <= (not Q3 and not Q2 and not Q1 and not Q0 and E and not F and not G) or
        (not Q3 and not Q2 and not Q1 and E and not F and not G and not H) or
        (not Q3 and not Q2 and Q1 and not Q0 and not E and F and G) or
        (not Q3 and not Q2 and Q1 and E and F and G and not H) or
        (not Q3 and Q2 and not Q1 and not Q0 and not E and F and not G) or
        (not Q3 and Q2 and not Q1 and not E and F and not G and not H) or
        (not Q3 and Q2 and Q1 and not Q0 and not F and G) or
        (not Q3 and Q2 and Q1 and not E and not F and G and not H) or
        (Q3 and not Q2 and not Q1 and not Q0 and not E and not F and not G) or
        (Q3 and not Q2 and not Q1 and not E and not F and not G and not H) or
        (not Q3 and not Q2 and not Q1 and Q0 and not E and F and G and H) or
        (not Q3 and not Q2 and Q1 and Q0 and not E and F and not G and H) or
        (not Q3 and Q2 and not Q1 and Q0 and not E and not F and G and H) or
        (not Q3 and Q2 and Q1 and Q0 and E and not F and not G and H) or
        (Q3 and not Q2 and not Q1 and Q0 and E and not F and not G and H);

  s2 <= (not Q3 and Q2 and not Q0 and not F and not G) or
        (not Q3 and not Q2 and not Q1 and not Q0 and not E and F) or
        (not Q3 and not Q2 and not Q0 and not E and F and not G) or
        (not Q3 and not Q2 and not Q1 and not E and F and not H) or
        (not Q3 and not Q2 and not E and F and not G and not H) or
        (not Q3 and not Q2 and Q1 and not E and not F and G) or
        (not Q3 and Q2 and not Q1 and not Q0 and not E and not F) or
        (not Q3 and Q2 and not Q1 and not Q0 and not F and not H) or
        (not Q3 and Q2 and E and not F and not G and H) or
        (not Q3 and Q2 and Q1 and not F and not G and not H) or
        (Q3 and not Q2 and not Q1 and not E and F and G) or
        (not Q3 and not Q2 and Q0 and not E and not F and G and H) or
        (not Q2 and not Q1 and Q0 and not E and F and not G and H) or
        (not Q3 and not Q2 and Q1 and Q0 and not E and not F and H) or
        (Q3 and not Q2 and not Q1 and not Q0 and E and not F and not G) or
        (Q3 and not Q2 and not Q1 and E and not F and not G and not H) or
        (not Q3 and Q2 and Q1 and Q0 and not E and F and G and H);

  s1 <= (Q3 and not Q0 and E) or (Q3 and E and not H) or
        (Q1 and Q0 and E and H) or (Q2 and not Q1 and not Q0 and E) or
        (Q2 and not Q1 and E and not H) or (Q3 and not Q0 and F and not G) or
        (Q3 and F and not G and not H) or (Q3 and Q0 and G and H) or
        (not Q3 and not Q2 and not Q1 and not Q0 and G) or
        (not Q3 and not Q1 and not Q0 and not F and G) or
        (not Q3 and not Q2 and not Q1 and G and not H) or
        (not Q3 and not Q1 and not F and G and not H) or
        (not Q2 and Q1 and not Q0 and not E and not G) or
        (Q1 and not Q0 and not E and not F and not G) or
        (not Q2 and Q1 and not E and not G and not H) or
        (Q1 and not E and not F and not G and not H) or
        (Q2 and Q1 and not Q0 and F and G) or
        (Q2 and Q1 and F and G and not H) or
        (not Q2 and Q1 and Q0 and not F and G and H) or
        (Q2 and not Q1 and Q0 and F and G and H) or
        (Q2 and Q1 and Q0 and F and not G and H) or
        (not Q3 and not Q2 and not Q1 and Q0 and not E and not G and H) or
        (not Q3 and not Q1 and Q0 and not E and not F and not G and H);

  s0 <= (not Q3 and not Q0 and not E and H) or
        (not Q3 and Q0 and not E and not H) or
        (not Q2 and not Q1 and not Q0 and not E and H) or
        (not Q3 and not Q0 and not F and not G and H) or
        (not Q2 and not Q1 and Q0 and not E and not H) or
        (not Q3 and Q0 and not F and not G and not H) or
        (not Q2 and not Q1 and not Q0 and not F and not G and H) or
        (not Q2 and not Q1 and Q0 and not F and not G and not H);

  -- Rotor: cableado interno del rotor
  -- Asigna un valor de salida a cada valor de entrada
  ro3 <= (s2 and not s1 and s0) or (not s2 and s1 and s0);
  ro2 <= (s1 and not s0) or (s2 and s1) or (s3 and not s1 and not s0);
  ro1 <= (not s3 and not s2 and not s1) or (s1 and not s0);
  ro0 <= (not s1 and s0) or (s2 and s1 and not s0) or (s3 and not s2);

  -- Reflector: conecta la salida del rotor con otro contacto
  -- del mismo rotor, asegurando que ninguna letra se codifique como sí misma
  r3 <= (not ro3 and not ro2 and not ro1);
  r2 <= (not ro3 and not ro2 and ro1) or (not ro3 and ro2 and not ro1);
  r1 <= (not ro3 and ro1);
  r0 <= (not ro3 and not ro0) or (not ro2 and not ro1 and not ro0);

  -- Rotor inverso: deshace el cableado interno del rotor
  -- Simula el camino de vuelta de la corriente
  f3 <= (not r3 and not r1 and r0);
  f2 <= (not r3 and not r1 and not r0) or (r2 and r1 and r0) or (r3 and r0);
  f1 <= (r2 and not r0) or (r2 and r1) or (r3 and not r0);
  f0 <= (not r2 and r0) or (r3) or (r2 and not r1 and not r0);

end arch_ENIGMA;
