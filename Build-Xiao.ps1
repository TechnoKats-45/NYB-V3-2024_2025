param(
    [string]$Cli = 'arduino-cli',
    [string]$Port
)
$ErrorActionPreference = 'Stop'
$board = 'esp32:esp32:XIAO_ESP32C3:CDCOnBoot=default'
# Arduino CLI requires a matching sketch name without spaces.
$stage = Join-Path ([IO.Path]::GetTempPath()) ("nyb-" + [guid]::NewGuid())
$sketch = Join-Path $stage 'Panel'
New-Item -ItemType Directory -Path $sketch | Out-Null
$source = Join-Path $PSScriptRoot 'NYB V3 2024_2025'
Copy-Item "$source\*.cpp","$source\*.h" -Destination $sketch
Copy-Item "$source\NYB V3 2024_2025.ino" "$sketch\Panel.ino"
& $Cli compile --fqbn $board --build-path "$stage\build" $sketch
if ($LASTEXITCODE) { throw 'Panel build failed' }
if ($Port) {
    & $Cli upload --fqbn $board --port $Port --input-dir "$stage\build" $sketch
    if ($LASTEXITCODE) { throw 'Panel upload failed' }
}
