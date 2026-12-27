param(
  [string]$Version = "",
  [string]$Repo = "zulfumirza/gur-code-releases",
  [string]$InstallDir = (Join-Path $HOME ".gur-code\bin"),
  [switch]$NoLaunch
)

$ErrorActionPreference = "Stop"

$arch = if ([System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture -eq [System.Runtime.InteropServices.Architecture]::Arm64) {
  "arm64"
} else {
  "x64"
}

$asset = "gur-code-windows-$arch.zip"
if ($Version) {
  $tag = $Version.TrimStart("v")
  $url = "https://github.com/$Repo/releases/download/v$tag/$asset"
} else {
  $url = "https://github.com/$Repo/releases/latest/download/$asset"
}

$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("gur-code-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null

try {
  $zipPath = Join-Path $tmp $asset
  Write-Host "Gur Code indiriliyor (windows-$arch)..."
  Invoke-WebRequest -Uri $url -OutFile $zipPath -UseBasicParsing

  Expand-Archive -Path $zipPath -DestinationPath $tmp -Force
  $bin = Get-ChildItem -Path $tmp -Recurse -File | Where-Object { $_.Name -in @("gur.exe", "gur-code.exe", "opencode.exe") } | Select-Object -First 1
  if (-not $bin) {
    throw "Could not find gur.exe in $asset"
  }

  New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
  # Stop any running gur / gur-code background server locking the binary on Windows
  Get-Process -Name "gur", "gur-code" -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
  Start-Sleep -Milliseconds 400

  $gurExe = Join-Path $InstallDir "gur.exe"
  Copy-Item $bin.FullName $gurExe -Force
  try {
    Copy-Item $bin.FullName (Join-Path $InstallDir "gur-code.exe") -Force
  } catch {
    # Legacy gur-code.exe may still be releasing file handle; gur.exe is primary
  }

  $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
  if ($userPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$InstallDir;$userPath", "User")
  }
  if ($env:Path -notlike "*$InstallDir*") {
    $env:Path = "$InstallDir;$env:Path"
  }

  Write-Host ""
  Write-Host "Gur Code kuruldu: $gurExe"
  Write-Host "Sonraki acilislarda sadece 'gur' yazmaniz yeterli."
  Write-Host ""
} finally {
  Remove-Item -Path $tmp -Recurse -Force -ErrorAction SilentlyContinue
}

if (-not $NoLaunch) {
  & (Join-Path $InstallDir "gur.exe")
}
