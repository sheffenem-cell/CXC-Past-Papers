# Fix 'node' not recognized on Windows

This short guide helps you resolve the PowerShell error: `node : The term 'node' is not recognized ...`.

1) Run the helper script (recommended first)
- Open PowerShell (normal user) in the project root and run:
  .\scripts\check-node.ps1
- The script will:
  - detect if node is available
  - attempt to add common Node install folders to your User PATH
  - open installers if Node is not installed

2) If Node is not installed — recommended: nvm-windows
- Download nvm-windows from: https://github.com/coreybutler/nvm-windows/releases/latest
- Run the installer and follow prompts.
- After installation, open a NEW PowerShell and run:
  nvm install 18.20.0
  nvm use 18.20.0
  node -v
  npm -v

3) Alternate: Official Node LTS installer
- Download the LTS Windows installer from: https://nodejs.org/en/download/
- Run the installer. After install, open a NEW PowerShell and run:
  node -v
  npm -v

4) If Node is installed but PowerShell still says 'node' not recognized
- Close all PowerShell windows and open a new one (PATH changes require new shells).
- Run these checks and paste results if you need help:
  Get-Command node -ErrorAction SilentlyContinue
  where.exe node
  $env:Path

5) If PATH needs manual fix (example)
- If `where.exe node` returns a path like `C:\Program Files\nodejs\node.exe` then add `C:\Program Files\nodejs` to your User PATH:

  # Run in PowerShell (adjust path if different)
  $nodeDir = 'C:\Program Files\nodejs'
  [Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path','User') + ';' + $nodeDir, 'User')

- Close and reopen PowerShell and verify with `node -v`.

6) After node is available
- From project root run:
  npm install --no-audit --no-fund
  npm run dev

If you want, I can update package.json devDependencies to match local TypeScript/react types; paste `node -v` and `npm -v` after installation and I will continue.