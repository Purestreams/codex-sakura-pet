$ErrorActionPreference = "Stop"

$destination = Join-Path $HOME ".codex\pets\sakura"
New-Item -ItemType Directory -Force -Path $destination | Out-Null

Copy-Item -LiteralPath (Join-Path $PSScriptRoot "pet.json") -Destination $destination -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot "spritesheet.webp") -Destination $destination -Force

Write-Host "Sakura installed to $destination"
Write-Host "Restart Codex, then select Sakura from the pet selector."
