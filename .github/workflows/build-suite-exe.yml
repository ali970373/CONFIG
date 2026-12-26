name: Build Single Windows EXE

on:
  push:
  workflow_dispatch:

jobs:
  build-exe:
    runs-on: windows-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Ensure Inno Setup is available
        shell: pwsh
        run: |
          if (-not (Test-Path "C:\Program Files (x86)\Inno Setup 6\ISCC.exe")) {
            choco install innosetup -y --no-progress
          }

      - name: Compile single CAN_Tools_Setup.exe
        shell: pwsh
        run: |
          & "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" setup.iss

      - name: Upload CAN_Tools_Setup.exe
        uses: actions/upload-artifact@v4
        with:
          name: CAN_Tools_Single_EXE
          path: dist/CAN_Tools_Setup.exe
