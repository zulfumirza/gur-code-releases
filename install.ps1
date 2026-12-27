param(
  [string]$Version = "",
  [string]$Repo = "zulfumirza/gur-code-releases",
  [string]$InstallDir = (Join-Path $HOME ".gur-code\bin")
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
  Write-Host "Downloading Gur Code (windows-$arch) from $Repo..."
  Invoke-WebRequest -Uri $url -OutFile $zipPath -UseBasicParsing

  Expand-Archive -Path $zipPath -DestinationPath $tmp -Force
  $bin = Get-ChildItem -Path $tmp -Recurse -File | Where-Object { $_.Name -in @("gur-code.exe", "opencode.exe") } | Select-Object -First 1
  if (-not $bin) {
    throw "Could not find gur-code.exe in $asset"
  }

  New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
  Copy-Item $bin.FullName (Join-Path $InstallDir "gur-code.exe") -Force
  Copy-Item $bin.FullName (Join-Path $InstallDir "gur.exe") -Force

  $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
  if ($userPath -notlike "*$InstallDir*") {
    [Environment]::SetEnvironmentVariable("Path", "$InstallDir;$userPath", "User")
  }

  Write-Host ""
  Write-Host "Gur Code installed to $InstallDir\gur-code.exe"
  Write-Host "Restart PowerShell, then set `$env:GUR_CODE_API_KEY and run: gur-code"
} finally {
  Remove-Item -Path $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
