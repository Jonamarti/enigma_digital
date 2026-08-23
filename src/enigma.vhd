library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ENIGMA is
port (
  -- Contador BCD: entradas T de los flip-flops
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

  -- Mensaje de entrada (4 bits BCD: 0-9, msg3=MSB)
  msg3: in  STD_LOGIC;
  msg2: in  STD_LOGIC;
  msg1: in  STD_LOGIC;
  msg0: in  STD_LOGIC;
  sum3: inout STD_LOGIC;
  sum2: inout STD_LOGIC;
  sum1: inout STD_LOGIC;
  sum0: inout STD_LOGIC;

  -- Rotor: salida del rotor
  rot3: inout STD_LOGIC;
  rot2: inout STD_LOGIC;
  rot1: inout STD_LOGIC;
  rot0: inout STD_LOGIC;

  -- Reflector
  ref3: inout STD_LOGIC;
  ref2: inout STD_LOGIC;
  ref1: inout STD_LOGIC;
  ref0: inout STD_LOGIC;

  -- Rotor inverso: deshace la permutacion del rotor
  inv3: inout STD_LOGIC;
  inv2: inout STD_LOGIC;
  inv1: inout STD_LOGIC;
  inv0: inout STD_LOGIC;

  -- Salida cifrada
  out3: out STD_LOGIC;
  out2: out STD_LOGIC;
  out1: out STD_LOGIC;
  out0: out STD_LOGIC
);
end ENIGMA;

architecture arch_ENIGMA of ENIGMA is
  signal sub3, sub2, sub1, sub0 : std_logic;
begin

  -- Flip-flop T para Q3 (MSB del contador)
  process (clk, clr3)
  begin
    if clr3 = '1' then
      Q3 <= '0';
    elsif (clk'event and clk = '1') then
      if T3 = '0' then
        Q3 <= Q3;
      elsif T3 = '1' then
        Q3 <= not Q3;
      end if;
    end if;
  end process;

  -- Flip-flop T para Q2
  process (clk, clr2)
  begin
    if clr2 = '1' then
      Q2 <= '0';
    elsif (clk'event and clk = '1') then
      if T2 = '0' then
        Q2 <= Q2;
      elsif T2 = '1' then
        Q2 <= not Q2;
      end if;
    end if;
  end process;

  -- Flip-flop T para Q1
  process (clk, clr1)
  begin
    if clr1 = '1' then
      Q1 <= '0';
    elsif (clk'event and clk = '1') then
      if T1 = '0' then
        Q1 <= Q1;
      elsif T1 = '1' then
        Q1 <= not Q1;
      end if;
    end if;
  end process;

  -- Flip-flop T para Q0 (LSB del contador)
  process (clk, clr0)
  begin
    if clr0 = '1' then
      Q0 <= '0';
    elsif (clk'event and clk = '1') then
      if T0 = '0' then
        Q0 <= Q0;
      elsif T0 = '1' then
        Q0 <= not Q0;
      end if;
    end if;
  end process;

  -- Sumador modulo 10: (Q + msg) mod 10
  -- Implementacion compacta usando ieee.numeric_std
  process (Q3, Q2, Q1, Q0, msg3, msg2, msg1, msg0)
    variable q_bits, inp_bits : unsigned(3 downto 0);
    variable sum : integer;
    variable result : unsigned(3 downto 0);
  begin
    q_bits   := unsigned'(Q3   & Q2   & Q1   & Q0);
    inp_bits := unsigned'(msg3 & msg2 & msg1 & msg0);
    -- Antes del reset las entradas valen 'U'; propagar 'X' en vez de
    -- llamar a to_integer, que emitiria un aviso de metavalor por cada bit.
    if is_x(std_logic_vector(q_bits)) or is_x(std_logic_vector(inp_bits)) then
      result := (others => 'X');
    else
      sum    := (to_integer(q_bits) + to_integer(inp_bits)) mod 10;
      result := to_unsigned(sum, 4);
    end if;
    sum3 <= result(3);
    sum2 <= result(2);
    sum1 <= result(1);
    sum0 <= result(0);
  end process;

  -- Rotor: cableado interno del rotor
  -- Asigna un valor de salida a cada valor de entrada
  rot3 <= (sum2 and not sum1 and sum0) or (not sum2 and sum1 and sum0);
  rot2 <= (sum1 and not sum0) or (sum2 and sum1) or (sum3 and not sum1 and not sum0);
  rot1 <= (not sum3 and not sum2 and not sum1) or (sum1 and not sum0);
  rot0 <= (not sum1 and sum0) or (sum2 and sum1 and not sum0) or (sum3 and not sum2);

  -- Reflector: conecta la salida del rotor con otro contacto
  -- del mismo rotor, asegurando que ninguna letra se codifique como si misma
  ref3 <= (not rot3 and not rot2 and not rot1);
  ref2 <= (not rot3 and not rot2 and rot1) or (not rot3 and rot2 and not rot1);
  ref1 <= (not rot3 and rot1);
  ref0 <= (not rot3 and not rot0) or (not rot2 and not rot1 and not rot0);

  -- Rotor inverso: deshace el cableado interno del rotor
  -- Simula el camino de vuelta de la corriente
  inv3 <= (not ref3 and not ref1 and ref0);
  inv2 <= (not ref3 and not ref1 and not ref0) or (ref2 and ref1 and ref0) or (ref3 and ref0);
  inv1 <= (ref2 and not ref0) or (ref2 and ref1) or (ref3 and not ref0);
  inv0 <= (not ref2 and ref0) or (ref3) or (ref2 and not ref1 and not ref0);

  -- Restador modulo 10: (inv - counter) mod 10
  -- Implementacion compacta usando ieee.numeric_std
  process (inv3, inv2, inv1, inv0, Q3, Q2, Q1, Q0)
    variable ri_bits, q_bits : unsigned(3 downto 0);
    variable diff : integer;
    variable result : unsigned(3 downto 0);
  begin
    ri_bits := unsigned'(inv3 & inv2 & inv1 & inv0);
    q_bits  := unsigned'(Q3   & Q2   & Q1   & Q0);
    -- Mismo criterio que el sumador: propagar 'X' si hay metavalores.
    if is_x(std_logic_vector(ri_bits)) or is_x(std_logic_vector(q_bits)) then
      result := (others => 'X');
    else
      diff   := (to_integer(ri_bits) - to_integer(q_bits)) mod 10;
      result := to_unsigned(diff, 4);
    end if;
    sub3 <= result(3);
    sub2 <= result(2);
    sub1 <= result(1);
    sub0 <= result(0);
  end process;

  -- Salida final: resultado del restador
  out3 <= sub3;
  out2 <= sub2;
  out1 <= sub1;
  out0 <= sub0;

end arch_ENIGMA;
