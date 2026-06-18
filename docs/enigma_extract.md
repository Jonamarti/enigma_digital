# Máquina Enigma Digital — Proyecto Electrónica Digital 2017/2018

**Autores:** ----------

---

## Índice original del PDF

1. Contexto histórico
   - 1.1 Criptoanálisis básico
   - 1.2 Otros cifrados
2. Funcionamiento de la máquina Enigma
   - 2.1 Encriptado
   - 2.2 Descifrado
3. Rompiendo Enigma
   - 3.1 Tras la guerra, revelación pública
4. "Nuestra" máquina Enigma

---


## 4. "Nuestra" máquina Enigma

### Diferencias con la máquina original

1. **Señales de 4 bits** (del 0 al 9), aunque se podría ampliar a mayores tamaños a costa de un crecimiento exponencial de circuitos lógicos.

2. **Sin partes móviles**: se ha sustituido la parte giratoria del rotor por un **contador de 0 a 9** compuesto por 4 flip-flops T. Este contador simula el desplazamiento que produce la parte giratoria del rotor: al mensaje a codificar se le suma el número de veces que habría girado el rotor.

3. **Sumador módulo 10**: si la suma del valor del mensaje y el contador es mayor que 9, se le resta 10.

4. **Doble rotor**: el resultado de la suma pasa por el circuito que simula el cableado interno del rotor, luego por el reflector, y luego por un **rotor inverso** que deshace el cableado (simula el camino de vuelta).

5. **Decodificado diferente**: a diferencia de la Enigma original, para decodificar se pasa el valor cifrado SIN sumar el contador por rotor → reflector → rotor inverso, y al resultado se le **resta** el valor del contador (con módulo 10).

### Ejemplo de codificación/decodificación

| Paso | Valor | Notas |
|------|-------|-------|
| Mensaje original | 3 (0011) | Input |
| Contador | 9 (1001) | |
| Suma mód 10 | 2 (0010) | 3+9=12 → 12-10=2 |
| Rotor (2→6) | 6 (0110) | Cableado interno |
| Reflector (6→3) | 3 (0011) | |
| Rotor inverso (3→1) | **1 (0001)** | ✅ Mensaje cifrado |
| Rotor inv. + Ref + Rotor (1→2) | 2 (0010) | Sin sumar contador |
| Resta mód 10 | 3 (0011) | 2-9=-7 → -7+10=3 ✅ |

### Código VHDL

El código fuente VHDL está en [`src/enigma.vhd`](../src/enigma.vhd) y su testbench en [`src/enigma_tb.vhd`](../src/enigma_tb.vhd).

### Visualización con GTKWave/Surfer

En el proyecto original se usó GTKWave para visualizar las formas de onda. Para regenerar la simulación:

```powershell
# Con GHDL:
ghdl -a src/enigma.vhd
ghdal -a src/enigma_tb.vhd
ghdl -e ENIGMA_tb
ghdl -r ENIGMA_tb --vcd=enigma.vcd

# Ver con Surfer (alternativa moderna):
surfer enigma.vcd

# O con GTKWave:
gtkwave enigma.vcd
```

---
