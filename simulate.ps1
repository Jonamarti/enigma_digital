# Script de simulacion para la maquina Enigma VHDL
# Requisitos:
#   1. GHDL instalado (https://github.com/ghdl/ghdl)
#   2. Surfer (opcional) para visualizar waveforms: https://github.com/surfer-project/surfer
#   3. GTKWave (opcional) alternativa clasica
#
# Uso:
#   .\simulate.ps1          -> compila, simula y genera enigma.vcd
#   .\simulate.ps1 -view    -> ademas abre Surfer (o GTKWave si no existe Surfer)
#   .\simulate.ps1 -test    -> ejecuta la suite de tests y genera enigma_test.vcd
#   .\simulate.ps1 -clean   -> limpia archivos generados

param(
  [switch]$view,
  [switch]$test,
  [switch]$clean
)

$ErrorActionPreference = "Stop"
$ROOT = Split-Path -Parent $MyInvocation.MyCommand.Path
$SRC  = Join-Path $ROOT "src"

# GHDL escribe la libreria de trabajo (work-obj08.cf) en el directorio actual,
# no junto al script. Sin esto, los artefactos caen donde el usuario invoque el
# script y -clean, que solo borra de $ROOT, no los encuentra.
Set-Location $ROOT

if ($clean) {
  Write-Host "Limpiando archivos generados..." -ForegroundColor Yellow
  Remove-Item -Path "$ROOT\*.vcd" -ErrorAction SilentlyContinue
  Remove-Item -Path "$ROOT\*.o" -ErrorAction SilentlyContinue
  Remove-Item -Path "$ROOT\*.cf" -ErrorAction SilentlyContinue
  Remove-Item -Path "$ROOT\*.exe" -ErrorAction SilentlyContinue
  Remove-Item -Path "$ROOT\*.gcda" -ErrorAction SilentlyContinue
  Remove-Item -Path "$ROOT\*.gcno" -ErrorAction SilentlyContinue
  Write-Host "OK" -ForegroundColor Green
  exit
}

if ($test) {
  Write-Host "=== Compilando ENIGMA.vhd ..." -ForegroundColor Cyan
  ghdl -a --std=08 "$SRC\enigma.vhd"
  if ($LASTEXITCODE -ne 0) { exit 1 }

  Write-Host "=== Compilando ENIGMA_tb_auto.vhd ..." -ForegroundColor Cyan
  ghdl -a --std=08 "$SRC\enigma_tb_auto.vhd"
  if ($LASTEXITCODE -ne 0) { exit 1 }

  Write-Host "=== Elaborando ENIGMA_TB_AUTO ..." -ForegroundColor Cyan
  ghdl -e --std=08 ENIGMA_TB_AUTO
  if ($LASTEXITCODE -ne 0) { exit 1 }

  Write-Host "=== Ejecutando tests ..." -ForegroundColor Cyan
  # --stop-time es una red de seguridad: el testbench termina solo con
  # std.env.stop(0), pero si alguna vez se rompe eso, el run no se cuelga.
  ghdl -r --std=08 ENIGMA_TB_AUTO --vcd="$ROOT\enigma_test.vcd" --stop-time=1ms
  if ($LASTEXITCODE -ne 0) { exit 1 }

  Write-Host "=== Test suite finalizado exitosamente (enigma_test.vcd generado)" -ForegroundColor Green
  exit
}

Write-Host "=== Compilando ENIGMA.vhd ..." -ForegroundColor Cyan
ghdl -a --std=08 "$SRC\enigma.vhd"
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "=== Compilando ENIGMA_tb.vhd ..." -ForegroundColor Cyan
ghdl -a --std=08 "$SRC\enigma_tb.vhd"
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "=== Elaborando ENIGMA_tb ..." -ForegroundColor Cyan
ghdl -e --std=08 ENIGMA_tb
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "=== Simulando y generando enigma.vcd ..." -ForegroundColor Cyan
ghdl -r --std=08 ENIGMA_tb --vcd="$ROOT\enigma.vcd" --stop-time=30ns
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "=== Simulacion completada: enigma.vcd generado" -ForegroundColor Green

if ($view) {
  # Intentar abrir con Surfer primero, luego GTKWave
  $surfer = Get-Command surfer.exe -ErrorAction SilentlyContinue
  if ($surfer) {
    Write-Host "=== Abriendo Surfer ..." -ForegroundColor Cyan
    Start-Process surfer -ArgumentList "$ROOT\enigma.vcd"
  } else {
    $gtkwave = Get-Command gtkwave.exe -ErrorAction SilentlyContinue
    if ($gtkwave) {
      Write-Host "=== Abriendo GTKWave con anotaciones ..." -ForegroundColor Cyan
      Start-Process gtkwave -ArgumentList "$ROOT\enigma.vcd", "-S", "$ROOT\enigma_annotations.tcl"
    } else {
      Write-Host "No se encuentra Surfer ni GTKWave. Instalelos para visualizar." -ForegroundColor Red
      Write-Host "  Surfer:  https://surfer-project.org" -ForegroundColor Yellow
      Write-Host "  GTKWave: https://gtkwave.sourceforge.net" -ForegroundColor Yellow
    }
  }
}
