library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use std.env.all;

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
      msg3: in  STD_LOGIC;
      msg2: in  STD_LOGIC;
      msg1: in  STD_LOGIC;
      msg0: in  STD_LOGIC;
      sum3: inout STD_LOGIC;
      sum2: inout STD_LOGIC;
      sum1: inout STD_LOGIC;
      sum0: inout STD_LOGIC;
      rot3: inout STD_LOGIC;
      rot2: inout STD_LOGIC;
      rot1: inout STD_LOGIC;
      rot0: inout STD_LOGIC;
      ref3: inout STD_LOGIC;
      ref2: inout STD_LOGIC;
      ref1: inout STD_LOGIC;
      ref0: inout STD_LOGIC;
      inv3: inout STD_LOGIC;
      inv2: inout STD_LOGIC;
      inv1: inout STD_LOGIC;
      inv0: inout STD_LOGIC;
      out3: out STD_LOGIC;
      out2: out STD_LOGIC;
      out1: out STD_LOGIC;
      out0: out STD_LOGIC
    );
  end component;

  signal msg3, msg2, msg1, msg0 : std_logic;
  signal cnt3, cnt2, cnt1, cnt0 : std_logic;
  signal sum3, sum2, sum1, sum0 : std_logic;
  signal rot3, rot2, rot1, rot0 : std_logic;
  signal ref3, ref2, ref1, ref0 : std_logic;
  signal inv3, inv2, inv1, inv0 : std_logic;
  signal out3, out2, out1, out0 : std_logic;
  signal T3, T2, T1, T0 : std_logic;
  signal clk : std_logic := '0';
  signal clr3, clr2, clr1, clr0 : std_logic;

  -- Valores decodificados (para VCD legible)
  signal msg_int, cnt_int, sum_int, rot_int, ref_int, inv_int, out_int : integer;

  -- Decodifica cuatro bits a entero; devuelve -1 si algun bit es metavalor.
  function decode (b3, b2, b1, b0 : std_logic) return integer is
    variable v : std_logic_vector(3 downto 0);
  begin
    v := b3 & b2 & b1 & b0;
    if is_x(v) then
      return -1;
    end if;
    return to_integer(unsigned(v));
  end function;

begin

  -- Conversion de buses de 4 bits a enteros (para un VCD legible).
  -- Antes del reset los buses valen 'U', asi que se decodifican como -1
  -- en lugar de llamar a to_integer, que emitiria un aviso de metavalor.
  msg_int <= decode(msg3, msg2, msg1, msg0);
  cnt_int <= decode(cnt3, cnt2, cnt1, cnt0);
  sum_int <= decode(sum3, sum2, sum1, sum0);
  rot_int <= decode(rot3, rot2, rot1, rot0);
  ref_int <= decode(ref3, ref2, ref1, ref0);
  inv_int <= decode(inv3, inv2, inv1, inv0);
  out_int <= decode(out3, out2, out1, out0);
  haz: ENIGMA port map (
    T3 => T3, T2 => T2, T1 => T1, T0 => T0,
    clk => clk, clr3 => clr3, clr2 => clr2, clr1 => clr1, clr0 => clr0,
    Q3 => cnt3, Q2 => cnt2, Q1 => cnt1, Q0 => cnt0,
    msg3 => msg3, msg2 => msg2, msg1 => msg1, msg0 => msg0,
    sum3 => sum3, sum2 => sum2, sum1 => sum1, sum0 => sum0,
    rot3 => rot3, rot2 => rot2, rot1 => rot1, rot0 => rot0,
    ref3 => ref3, ref2 => ref2, ref1 => ref1, ref0 => ref0,
    inv3 => inv3, inv2 => inv2, inv1 => inv1, inv0 => inv0,
    out3 => out3, out2 => out2, out1 => out1, out0 => out0
  );

  -- Ecuaciones de excitacion del contador BCD 0-9
  T3 <= (cnt3 and cnt0) or (cnt2 and cnt1 and cnt0);
  T2 <= (cnt1 and cnt0);
  T1 <= (not cnt3 and cnt0);
  T0 <= '1';

  process begin
    -- Paso 1: Todo indefinido
    msg3 <= 'X'; msg2 <= 'X'; msg1 <= 'X'; msg0 <= 'X';
    clk <= 'X';
    clr3 <= 'X'; clr2 <= 'X'; clr1 <= 'X'; clr0 <= 'X';
    wait for 0.00001 ns;

    -- Paso 2: clr=0, clk=0, input=0
    msg3 <= '0'; msg2 <= '0'; msg1 <= '0'; msg0 <= '0';
    clk <= '0';
    clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
    wait for 1 ns;

    -- Paso 3: Activar reset
    msg3 <= '0'; msg2 <= '0'; msg1 <= '0'; msg0 <= '0';
    clk <= '0';
    clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
    wait for 1 ns;

    -- Paso 4: Rising edge con clr=1 (reset del contador a 0)
    msg3 <= '0'; msg2 <= '0'; msg1 <= '0'; msg0 <= '0';
    clk <= '1';
    clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
    wait for 1 ns;

    -- Secuencia de entrada: 0, 1, 2, ..., 9
    for i in 0 to 9 loop
      -- Setup: clk=0, aplicar input i
      msg3 <= to_unsigned(i, 4)(3);
      msg2 <= to_unsigned(i, 4)(2);
      msg1 <= to_unsigned(i, 4)(1);
      msg0 <= to_unsigned(i, 4)(0);
      clk <= '0';
      clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
      wait for 1 ns;

      -- Capture: clk=1, contador avanza
      msg3 <= to_unsigned(i, 4)(3);
      msg2 <= to_unsigned(i, 4)(2);
      msg1 <= to_unsigned(i, 4)(1);
      msg0 <= to_unsigned(i, 4)(0);
      clk <= '1';
      clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
      wait for 1 ns;
    end loop;

    -- Paso final: Lectura
    msg3 <= '0'; msg2 <= '0'; msg1 <= '0'; msg0 <= '0';
    clk <= '0';
    clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
    wait for 1 ns;

    report "Fin de la simulacion. Ver enigma.vcd con Surfer o GTKWave."
      severity note;
    std.env.stop(0);
  end process;
end arch_ENIGMA_tb;
