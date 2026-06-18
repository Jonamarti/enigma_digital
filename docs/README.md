# Máquina Enigma Digital — VHDL

Proyecto de **Electrónica Digital** (2017/2018) que implementa una réplica digital de la máquina Enigma en VHDL.

## Estructura del proyecto

```
enigma/
├── src/
│   ├── enigma.vhd         # Entidad principal con todos los componentes
│   └── enigma_tb.vhd      # Testbench para simulación
├── docs/
│   ├── README.md          # Este archivo
│   ├── enigma_extract.md  # Texto  extraído del PDF original
├── simulate.ps1           # Script de simulación (Windows PowerShell)
```

## Descripción del diseño

El diseño implementa una versión simplificada de la máquina Enigma original:

1. **Señales de 4 bits** (0-9 en BCD) en lugar de las 26 letras del alfabeto
2. **Contador BCD de 0 a 9** con 4 flip-flops T que simula el giro del rotor
3. **Sumador módulo 10**: (mensaje + contador) mod 10
4. **Rotor**: circuito combinacional que realiza una permutación fija de los valores
5. **Reflector**: circuito que conecta la salida con una ruta diferente de vuelta
6. **Rotor inverso**: deshace la permutación del rotor (simula el camino de vuelta)

### Flujo de codificación

```
Mensaje → Suma mód 10 (+ contador) → Rotor → Reflector → Rotor inverso → Cifrado
```

### Flujo de decodificación

```
Cifrado → Rotor → Reflector → Rotor inverso → Resta mód 10 (- contador) → Mensaje
```

## Requisitos

- **GHDL** (simulador VHDL): https://github.com/ghdl/ghdl
- **Surfer** (visualizador de waveforms, recomendado): https://surfer-project.org
- **GTKWave** (alternativa clásica): https://gtkwave.sourceforge.net

## Cómo simular

### Con el script (PowerShell):

```powershell
.\simulate.ps1          # Compila y simula
.\simulate.ps1 -view    # Compila, simula y abre visualizador
.\simulate.ps1 -clean   # Limpia archivos generados
```

### Manualmente con GHDL:

```powershell
ghdl -a --std=08 src\enigma.vhd
ghdl -a --std=08 src\enigma_tb.vhd
ghdl -e --std=08 ENIGMA_tb
ghdl -r --std=08 ENIGMA_tb --vcd=enigma.vcd
```

### Visualizar waveforms:

```powershell
# Con Surfer (moderno)
surfer enigma.vcd

# Con GTKWave (clásico)
gtkwave enigma.vcd
```

## Visualizadores modernos

| Herramienta | Descripción |
|---|---|
| **Surfer** | Visualizador moderno e interactivo. Open source. |
| **WaveTrace (VS Code)** | Extensión para VS Code, integrada limpiamente. |
| **GTKWave** | El clásico de siempre, funcional y ligero. |
| **EDA Playground** | Simulación online en el navegador (sin instalar nada). |
