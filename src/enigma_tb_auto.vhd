library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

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

  type slv4 is array (3 downto 0) of std_logic;

  function to_int(v : slv4) return integer is
    variable tmp : unsigned(3 downto 0);
  begin
    for i in 0 to 3 loop
      if v(i) = '1' then
        tmp(i) := '1';
      else
        tmp(i) := '0';
      end if;
    end loop;
    return to_integer(tmp);
  end function;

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

  T3 <= (Q3 and Q0) or (Q2 and Q1 and Q0);
  T2 <= (Q1 and Q0);
  T1 <= (not Q3 and Q0);
  T0 <= '1';

  clk <= not clk after 1 ns;

  process is
    procedure set_counter(val : integer) is
    begin
      clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
      wait for 1 ps;
      clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
      wait for 1 ps;
      for i in 1 to val loop
        wait until rising_edge(clk);
        wait for 1 ps;
      end loop;
      wait for 1 ps;
    end procedure;

    procedure apply_input(val : integer) is
      variable v : unsigned(3 downto 0);
    begin
      v := to_unsigned(val, 4);
      E <= v(3); F <= v(2); G <= v(1); H <= v(0);
      wait for 1 ps;
    end procedure;

    function read_slv(b3, b2, b1, b0 : std_logic) return slv4 is
      variable r : slv4;
    begin
      r(3) := b3; r(2) := b2; r(1) := b1; r(0) := b0;
      return r;
    end function;

    variable ro_v, rf_v : slv4;
    variable encoded_v, decoded_v : slv4;
    variable encoded, decoded, ro_val, rf_val : integer;
    variable errors : integer := 0;
    variable total  : integer := 0;
  begin
    -- Initialization: drive unused inputs to 0
    ic3 <= '0'; ic2 <= '0'; ic1 <= '0'; ic0 <= '0';
    e3  <= '0'; e2  <= '0'; e1  <= '0'; e0  <= '0';

    -- Synchronous reset: assert reset, wait for clock edge
    clr3 <= '1'; clr2 <= '1'; clr1 <= '1'; clr0 <= '1';
    wait until rising_edge(clk);
    wait for 0 ns;
    clr3 <= '0'; clr2 <= '0'; clr1 <= '0'; clr0 <= '0';
    wait for 0 ns;
    -- Counter is now at 0, all signals settled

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

        ro_v := read_slv(ro3, ro2, ro1, ro0);
        rf_v := read_slv(r3, r2, r1, r0);
        ro_val := to_int(ro_v);
        rf_val := to_int(rf_v);

        total := total + 1;

        if ro_val = rf_val then
          report "FAIL: reflector maps value to itself." &
                 " c=" & integer'image(c) &
                 " m=" & integer'image(m) &
                 " ro=" & integer'image(ro_val) &
                 " rf=" & integer'image(rf_val)
            severity error;
          errors := errors + 1;
        end if;
      end loop;
    end loop;

    if errors = 0 then
      report "  PASSED (" & integer'image(total) & " cases, no fixed points)";
    else
      report "FAILED: " & integer'image(errors) & " fixed point(s) found"
        severity failure;
    end if;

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
        encoded_v := read_slv(f3, f2, f1, f0);
        encoded := to_int(encoded_v);

        set_counter(c);
        apply_input(encoded);
        decoded_v := read_slv(f3, f2, f1, f0);
        decoded := to_int(decoded_v);

        total := total + 1;

        if decoded /= m then
          report "FAIL: encode/decode mismatch." &
                 " c=" & integer'image(c) &
                 " m=" & integer'image(m) &
                 " enc=" & integer'image(encoded) &
                 " dec=" & integer'image(decoded)
            severity error;
          errors := errors + 1;
        end if;
      end loop;
    end loop;

    if errors = 0 then
      report "  PASSED (" & integer'image(total) & " cases, all symmetric)";
    else
      report "FAILED: " & integer'image(errors) & " mismatch(es)"
        severity failure;
    end if;

    report "========================================";
    report "  ALL TESTS PASSED";
    report "========================================";

    wait;
  end process;
end test;
