# Sakura — Codex Pet

An animated Codex desktop pet based on the reference character below. Sakura uses the v2 pet format with all standard states plus 16 clockwise look directions.

![Reference character](assets/reference.png)

## Preview

![Sakura animation contact sheet](assets/contact-sheet.png)

### Look directions

![Sakura look directions](assets/look-directions.png)

## 中文快速安装

在 Windows 上克隆仓库后，于仓库目录打开 PowerShell：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

脚本会把 `pet.json` 和 `spritesheet.webp` 安装到：

```text
%USERPROFILE%\.codex\pets\sakura\
```

安装后重新启动 Codex，并在宠物选择器中选择 **Sakura**。

## Features

- Codex pet sprite format v2
- 8 × 11 atlas, 192 × 208 pixels per cell
- Idle, directional running, hair shake, jump, failure, waiting, active work, and review animations
- 16 continuous clockwise look directions
- Enlarged on-screen character scale
- No clapping, prayer-like, or hands-together poses
- Transparent, lossless WebP spritesheet

## Install on Windows

Clone this repository, open PowerShell in the repository folder, and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The script installs the two required files into:

```text
%USERPROFILE%\.codex\pets\sakura\
```

Restart Codex if it is open, then select **Sakura** from the pet selector.

## Manual installation

Create the custom pet directory and copy `pet.json` and `spritesheet.webp` into it.

### Windows PowerShell

```powershell
$dest = Join-Path $HOME ".codex\pets\sakura"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item .\pet.json, .\spritesheet.webp -Destination $dest -Force
```

### macOS or Linux

```bash
mkdir -p "$HOME/.codex/pets/sakura"
cp pet.json spritesheet.webp "$HOME/.codex/pets/sakura/"
```

After copying the files, restart Codex and select Sakura.

## Repository layout

```text
.
├── pet.json                 # Codex pet metadata
├── spritesheet.webp         # 1536 × 2288 v2 animation atlas
├── install.ps1              # Windows installer
└── assets/
    ├── reference.png        # Source visual reference
    ├── contact-sheet.png    # All animation rows
    └── look-directions.png  # Neutral pose + 16 directions
```

## Pet metadata

`pet.json` declares `spriteVersionNumber: 2` and points to the adjacent `spritesheet.webp`. Keep both files together when installing or redistributing the pet.

## Notes

The artwork in `assets/reference.png` is included as the visual reference for this derivative personal pet. Rights to the reference artwork remain with its respective owner.
