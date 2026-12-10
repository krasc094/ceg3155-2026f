# Usage (in the vhdl folder):
#   .\sim.ps1 tb_uartTx              simulate and open GTKWave
#   .\sim.ps1 tb_uartTx -Stop 2ms    stop at a given time
#   .\sim.ps1 tb_uartTx -NoWave      simulate only
#   .\sim.ps1 -All                   run every testbench, no GTKWave
param(
  [string]$TB = "",
  [string]$Stop = "",
  [switch]$NoWave,
  [switch]$All
)

$flags = @("--std=08", "-fsynopsys", "--workdir=work")
New-Item -ItemType Directory -Force work, waveform | Out-Null

$files = @(Get-ChildItem *.vhdl, components\*.vhdl, testbench\*.vhdl | ForEach-Object { $_.FullName })
ghdl -i @flags @files

function Run-TB([string]$name, [bool]$wave) {
  Write-Host "== $name" -ForegroundColor Cyan
  ghdl -m @flags $name
  if ($LASTEXITCODE -ne 0) { Write-Host "compile failed" -ForegroundColor Red; return }
  $run = @("--stop-delta=5000", "--wave=waveform\$name.ghw")
  if ($Stop -ne "") { $run += "--stop-time=$Stop" }
  ghdl -r @flags $name @run
  if ($wave) {
    $gtkw = "waveform\$name.gtkw"
    if (Test-Path $gtkw) { Start-Process gtkwave -ArgumentList "waveform\$name.ghw", $gtkw }
    else { Start-Process gtkwave -ArgumentList "waveform\$name.ghw" }
  }
}

if ($All) {
  Get-ChildItem testbench\*.vhdl | ForEach-Object { Run-TB $_.BaseName $false }
} elseif ($TB -ne "") {
  Run-TB $TB (-not $NoWave)
} else {
  Write-Host "Give a testbench name, e.g. .\sim.ps1 tb_uartTx (or -All)"
}
