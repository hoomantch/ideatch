<#
.SYNOPSIS
  Memasang skill buat-proyek ke OpenCode (global: ~/.config/opencode/skills/buat-proyek).

.DESCRIPTION
  Menyalin folder catalog\buat-proyek ke folder skill OpenCode. Bila -RepoUrl diisi,
  URL sumber template GitHub juga ditulis ke catalog\buat-proyek\source.txt (untuk
  di-commit) dan ke salinan skill yang terpasang.

.PARAMETER RepoUrl
  URL raw folder skill di GitHub, contoh:
  https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/buat-proyek

.PARAMETER Tujuan
  Folder tujuan pemasangan skill. Default: ~/.config/opencode/skills/buat-proyek

.EXAMPLE
  .\install.ps1

.EXAMPLE
  .\install.ps1 -RepoUrl "https://raw.githubusercontent.com/ayuna/alur-proyek/main/catalog/buat-proyek"
#>
param(
    [string]$RepoUrl = "",
    [string]$Tujuan = ""
)

$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$root = $PSScriptRoot
$sourceSkill = Join-Path $root "catalog\buat-proyek"
if (-not (Test-Path -LiteralPath (Join-Path $sourceSkill "SKILL.md"))) {
    throw "Folder skill tidak ditemukan: $sourceSkill"
}

if ([string]::IsNullOrWhiteSpace($Tujuan)) {
    $Tujuan = Join-Path $HOME ".config\opencode\skills\buat-proyek"
}

if (-not [string]::IsNullOrWhiteSpace($RepoUrl)) {
    $url = $RepoUrl.Trim().TrimEnd('/')
    if ($url -notmatch '^https?://') {
        throw "RepoUrl harus diawali http:// atau https://"
    }
    $sourceContent = @(
        "# Sumber template skill buat-proyek.",
        "# URL folder skill di GitHub (raw), diisi otomatis oleh install.ps1.",
        $url
    ) -join "`n"
    $sourceContent = $sourceContent + "`n"
    [System.IO.File]::WriteAllText((Join-Path $sourceSkill "source.txt"), $sourceContent, $utf8NoBom)
    Write-Host "source.txt di catalog\buat-proyek diperbarui (ingat commit + push ke GitHub)." -ForegroundColor Yellow
}

if (-not (Test-Path -LiteralPath $Tujuan)) {
    New-Item -ItemType Directory -Path $Tujuan -Force | Out-Null
}
Copy-Item -Path (Join-Path $sourceSkill "*") -Destination $Tujuan -Recurse -Force

$configuredUrl = ""
$destSource = Join-Path $Tujuan "source.txt"
if (Test-Path -LiteralPath $destSource) {
    foreach ($line in (Get-Content -LiteralPath $destSource -Encoding UTF8)) {
        $t = ([string]$line).Trim()
        if ($t.Length -eq 0) { continue }
        if ($t.StartsWith("#")) { continue }
        $configuredUrl = $t
        break
    }
}

Write-Host ""
Write-Host "Skill terpasang di: $Tujuan" -ForegroundColor Green
if ([string]::IsNullOrWhiteSpace($configuredUrl)) {
    Write-Host "Sumber template GitHub: BELUM DIATUR (sementara memakai template lokal/cache)." -ForegroundColor Yellow
    Write-Host "Setelah repo GitHub dibuat, jalankan:"
    Write-Host "  .\install.ps1 -RepoUrl `"https://raw.githubusercontent.com/<USER>/<REPO>/main/catalog/buat-proyek`""
} else {
    Write-Host "Sumber template GitHub: $configuredUrl"
}
Write-Host ""
Write-Host "Cara pakai di OpenCode:"
Write-Host "  - Ketik permintaan seperti: buat proyek baru bernama NamaProyek di D:\Projects"
Write-Host "  - atau panggil skill: @buat-proyek"
Write-Host ""
Write-Host "Contoh jalankan langsung:"
Write-Host "  powershell -ExecutionPolicy Bypass -File `"$Tujuan\scripts\buat-proyek.ps1`" -Nama NamaProyek -Lokasi `"D:\Projects`""
