# XIAO ESP32-C3 replacement panel

Use the XIAO header labels below. Connect a common ground and use 3.3 V UART signals.

| Panel signal | XIAO | GPIO |
| --- | --- | --- |
| From previous TX | D7 RX | 20 |
| To next RX | D6 TX | 21 |
| APA102 clock input | D8 SCK | 8 |
| APA102 data input | D10 MOSI | 10 |

USB CDC carries diagnostics. Serial1 forwards the existing four-byte packets at 115200 8N1. The animation buffer still covers 475 LEDs.

Install Arduino CLI and run these commands in PowerShell from the repository root.

```powershell
arduino-cli core install esp32:esp32@2.0.17
.\Build-Xiao.ps1 -Port COM7
```

Omit -Port for a build only. Use -Cli with the path to arduino-cli.exe if needed.
