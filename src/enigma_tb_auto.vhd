library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use std.env.all;

entity ENIGMA_TB_AUTO is
end ENIGMA_TB_AUTO;

architecture test of ENIGMA_TB_AUTO is
  component ENIGMA is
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
  signal sum3, sum2, sum1, sum0 : std_logic;
  signal T3, T2, T1, T0 : std_logic;
  signal clk : std_logic := '0';
  signal clr3, clr2, clr1, clr0 : std_logic;
  signal Q3, Q2, Q1, Q0 : std_logic;
  signal rot3, rot2, rot1, rot0 : std_logic;
  signal ref3, ref2, ref1, ref0 : std_logic;
  signal inv3, inv2, inv1, inv0 : std_logic;
  signal out3, out2, out1, out0 : std_logic;

  type int_table is array (0 to 9) of integer;

  -- Lee un bus de 4 bits como entero. Un metavalor ('U'/'X'/...) es un fallo
  -- del test, no un 0: leerlo como 0 dejaria pasar comprobaciones sobre basura.
  function read4 (name : string; b3, b2, b1, b0 : std_logic) return integer is
    variable v : std_logic_vector(3 downto 0);
  begin
    v := b3 & b2 & b1 & b0;
    assert not is_x(v)
      report "FATAL: el bus '" & name & "' contiene metavalores: " &
             std_logic'image(b3) & std_logic'image(b2) &
             std_logic'image(b1) & std_logic'image(b0)
      severity failure;
    return to_integer(unsigned(v));
  end function;

  -- Comprueba que los 10 valores de una tabla forman una permutacion de 0..9.
  function is_bijection (t : int_table) return boolean is
    variable seen : std_logic_vector(0 to 9) := (others => '0');
  begin
    for i in t'range loop
      if t(i) < 0 or t(i) > 9 then
        return false;
      end if;
      if seen(t(i)) = '1' then
        return false;
      end if;
      seen(t(i)) := '1';
    end loop;
    return true;
  end function;

begin
  haz: ENIGMA port map (
    T3 => T3, T2 => T2, T1 => T1, T0 => T0,
    clk => clk, clr3 => clr3, clr2 => clr2, clr1 => clr1, clr0 => clr0,
    Q3 => Q3, Q2 => Q2, Q1 => Q1, Q0 => Q0,
    msg3 => msg3, msg2 => msg2, msg1 => msg1, msg0 => msg0,
    sum3 => sum3, sum2 => sum2, sum1 => sum1, sum0 => sum0,
    rot3 => rot3, rot2 => rot2, rot1 => rot1, rot0 => rot0,
    ref3 => ref3, ref2 => ref2, ref1 => ref1, ref0 => ref0,
    inv3 => inv3, inv2 => inv2, inv1 => inv1, inv0 => inv0,
    out3 => out3, out2 => out2, out1 => out1, out0 => out0
  );

  -- Ecuaciones de excitacion del contador BCD 0-9
  T3 <= (Q3 and Q0) or (Q2 and Q1 and Q0);
  T2 <= (Q1 and Q0);
  T1 <= (not Q3 and Q0);
  T0 <= '1';

  -- El reloj lo pulsa el proceso de estimulo (procedimiento tick). Un generador
  -- libre "clk <= not clk after 1 ns" haria que el contador pudiera avanzar en
  -- mitad de una ventana de medida, volviendo los tests no deterministas.

  process is

    procedure tick is
    begin
      clk <= '1';
      wait for 1 ns;
      clk <= '0';
      wait for 1 ns;
    end procedure;

    -- El clr del DUT es ASINCRONO: basta con activarlo para poner Q a 0.
    -- Despues se avanza el contador con val pulsos de reloj completos.
    procedure set_counter (val : integer) is
    begin
      clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
      wait for 1 ns;
      clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
      wait for 1 ns;
      for i in 1 to val loop
        tick;
      end loop;
    end procedure;

    procedure apply_input (val : integer) is
      variable v : unsigned(3 downto 0);
    begin
      v := to_unsigned(val, 4);
      msg3 <= v(3); msg2 <= v(2); msg1 <= v(1); msg0 <= v(0);
      wait for 1 ns;
    end procedure;

    variable encoded, decoded, ro_val, rf_val, sm_val, q_val : integer;
    variable rot_tbl, ref_tbl, inv_tbl : int_table;
    variable errors : integer := 0;
    variable total  : integer := 0;

  begin
    -- Estado inicial conocido antes de la primera medida
    clk <= '0';
    msg3 <= '0'; msg2 <= '0'; msg1 <= '0'; msg0 <= '0';
    set_counter(0);

    report "========================================";
    report "  ENIGMA_TB_AUTO - Test Suite";
    report "========================================";

    -- =====================
    -- Test 1: Reflector never maps a value to itself
    -- =====================
    report "Test 1: Verifying reflector has no fixed points...";
    errors := 0;
    total  := 0;

    for c in 0 to 9 loop
      set_counter(c);
      for m in 0 to 9 loop
        apply_input(m);

        ro_val := read4("rot", rot3, rot2, rot1, rot0);
        rf_val := read4("ref", ref3, ref2, ref1, ref0);

        total := total + 1;

        assert ro_val /= rf_val
          report "FAIL: reflector maps value to itself." &
                 " c=" & integer'image(c) &
                 " m=" & integer'image(m) &
                 " ro=" & integer'image(ro_val) &
                 " rf=" & integer'image(rf_val)
          severity error;
        if ro_val = rf_val then
          errors := errors + 1;
        end if;
      end loop;
    end loop;

    assert errors = 0
      report "FAILED: " & integer'image(errors) & " fixed point(s) found"
      severity failure;
    report "  PASSED (" & integer'image(total) & " cases, no fixed points)";

    -- =====================
    -- Test 2: Encode/decode symmetry for all 100 combinations
    -- =====================
    report "Test 2: Verifying decode(encode(m)) == m for all states...";
    errors := 0;
    total  := 0;

    for c in 0 to 9 loop
      for m in 0 to 9 loop
        set_counter(c);
        apply_input(m);
        encoded := read4("out", out3, out2, out1, out0);

        set_counter(c);
        apply_input(encoded);
        decoded := read4("out", out3, out2, out1, out0);

        total := total + 1;

        assert decoded = m
          report "FAIL: encode/decode mismatch." &
                 " c=" & integer'image(c) &
                 " m=" & integer'image(m) &
                 " enc=" & integer'image(encoded) &
                 " dec=" & integer'image(decoded)
          severity error;
        if decoded /= m then
          errors := errors + 1;
        end if;
      end loop;
    end loop;

    assert errors = 0
      report "FAILED: " & integer'image(errors) & " mismatch(es)"
      severity failure;
    report "  PASSED (" & integer'image(total) & " cases, all symmetric)";

    -- =====================
    -- Test 3: BCD counter walks 0,1,...,9 and wraps back to 0
    -- =====================
    report "Test 3: Verifying BCD counter sequence 0-9 and wrap...";
    errors := 0;
    total  := 0;

    set_counter(0);
    q_val := read4("Q", Q3, Q2, Q1, Q0);
    total := total + 1;
    assert q_val = 0
      report "FAIL: counter not 0 after clear, got " & integer'image(q_val)
      severity error;
    if q_val /= 0 then
      errors := errors + 1;
    end if;

    -- Una vuelta completa: tras el pulso i el contador debe leer i mod 10.
    for i in 1 to 10 loop
      tick;
      q_val := read4("Q", Q3, Q2, Q1, Q0);
      total := total + 1;
      assert q_val = (i mod 10)
        report "FAIL: counter sequence." &
               " after " & integer'image(i) & " tick(s) expected " &
               integer'image(i mod 10) & " got " & integer'image(q_val)
        severity error;
      if q_val /= (i mod 10) then
        errors := errors + 1;
      end if;
    end loop;

    assert errors = 0
      report "FAILED: " & integer'image(errors) & " counter error(s)"
      severity failure;
    report "  PASSED (" & integer'image(total) & " states, 0-9 then wrap to 0)";

    -- =====================
    -- Test 4: Rotor and reflector are bijections; reflector is Ref(x) = 9 - x
    -- =====================
    report "Test 4: Verifying rotor/reflector are permutations of 0-9...";
    errors := 0;
    total  := 0;

    -- Con el contador a 0, sum = msg, asi que msg recorre toda la entrada
    -- del rotor. Se tabulan las tres etapas para reutilizarlas en el Test 5.
    set_counter(0);
    for s in 0 to 9 loop
      apply_input(s);

      sm_val := read4("sum", sum3, sum2, sum1, sum0);
      total  := total + 1;
      assert sm_val = s
        report "FAIL: adder with counter=0 should be identity." &
               " msg=" & integer'image(s) & " sum=" & integer'image(sm_val)
        severity error;
      if sm_val /= s then
        errors := errors + 1;
      end if;

      rot_tbl(s) := read4("rot", rot3, rot2, rot1, rot0);
      ref_tbl(s) := read4("ref", ref3, ref2, ref1, ref0);
      inv_tbl(s) := read4("inv", inv3, inv2, inv1, inv0);

      total := total + 1;
      assert ref_tbl(s) = 9 - rot_tbl(s)
        report "FAIL: reflector is not 9-x." &
               " rot=" & integer'image(rot_tbl(s)) &
               " ref=" & integer'image(ref_tbl(s)) &
               " expected " & integer'image(9 - rot_tbl(s))
        severity error;
      if ref_tbl(s) /= 9 - rot_tbl(s) then
        errors := errors + 1;
      end if;
    end loop;

    assert is_bijection(rot_tbl)
      report "FAIL: rotor is not a permutation of 0-9"
      severity error;
    if not is_bijection(rot_tbl) then
      errors := errors + 1;
    end if;

    assert is_bijection(ref_tbl)
      report "FAIL: reflector is not a permutation of 0-9"
      severity error;
    if not is_bijection(ref_tbl) then
      errors := errors + 1;
    end if;

    assert errors = 0
      report "FAILED: " & integer'image(errors) & " permutation error(s)"
      severity failure;
    report "  PASSED (" & integer'image(total) &
           " checks, rotor and reflector are bijections)";

    -- =====================
    -- Test 5: Inverse rotor really inverts the rotor, R(Ri(y)) = y
    -- =====================
    report "Test 5: Verifying R(Ri(y)) == y for all y...";
    errors := 0;
    total  := 0;

    -- ref_tbl recorre los 10 valores (Test 4), asi que inv_tbl(s) = Ri(ref_tbl(s))
    -- cubre Ri sobre todo el dominio. Reinyectando Ri(y) en el rotor debe
    -- devolver y exactamente.
    set_counter(0);
    for s in 0 to 9 loop
      apply_input(inv_tbl(s));
      ro_val := read4("rot", rot3, rot2, rot1, rot0);

      total := total + 1;
      assert ro_val = ref_tbl(s)
        report "FAIL: rotor/inverse-rotor are not inverses." &
               " y=" & integer'image(ref_tbl(s)) &
               " Ri(y)=" & integer'image(inv_tbl(s)) &
               " R(Ri(y))=" & integer'image(ro_val)
        severity error;
      if ro_val /= ref_tbl(s) then
        errors := errors + 1;
      end if;
    end loop;

    assert is_bijection(inv_tbl)
      report "FAIL: inverse rotor is not a permutation of 0-9"
      severity error;
    if not is_bijection(inv_tbl) then
      errors := errors + 1;
    end if;

    assert errors = 0
      report "FAILED: " & integer'image(errors) & " inverse error(s)"
      severity failure;
    report "  PASSED (" & integer'image(total) & " values, R(Ri(y)) == y)";

    report "========================================";
    report "  ALL TESTS PASSED";
    report "========================================";

    -- Termina la simulacion. Sin esto el run no acaba nunca.
    std.env.stop(0);
  end process;
end test;
