<#
.SYNOPSIS
  Membuat folder proyek baru dari kit alur pengembangan proyek.

.DESCRIPTION
  Menyalin template (KONSTITUSI.md, PROJECT.md, SPESIFIKASI.md, ROADMAP.md, KEPUTUSAN.md,
  SESI.md, AGENTS.md, PROMPT.md) ke folder proyek baru, menyalin gitignore.template menjadi
  .gitignore (jika belum ada), mengganti placeholder <Nama Proyek>, dan (opsional) inisialisasi
  git beserta commit awal.

.PARAMETER Nama
  Nama proyek / nama folder proyek baru. Wajib.

.PARAMETER Lokasi
  Folder induk tempat proyek akan dibuat. Default: folder aktif saat ini.

.PARAMETER TanpaGit
  Lewati inisialisasi git dan commit awal.

.PARAMETER Force
  Izinkan menyalin template ke folder yang sudah ada (file template dengan nama sama akan ditimpa).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\tools\mulai-proyek.ps1 -Nama TokoOnline -Lokasi "D:\Projects"

.EXAMPLE
  .\tools\mulai-proyek.ps1 -Nama CatatanHarian -TanpaGit
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Nama,

    [string]$Lokasi = ".",

    [switch]$TanpaGit,

    [switch]$Force
)

$ErrorActionPreference = "Stop"

# --- Validasi nama proyek ---------------------------------------------------
if ([string]::IsNullOrWhiteSpace($Nama)) {
    throw "Nama proyek tidak boleh kosong."
}
$Nama = $Nama.Trim()
$invalidChars = [System.IO.Path]::GetInvalidFileNameChars()
if ($Nama.IndexOfAny($invalidChars) -ge 0) {
    throw "Nama proyek mengandung karakter yang tidak valid: $Nama"
}

# --- Cari folder kit & template ---------------------------------------------
$kitDir = Split-Path -Parent $PSScriptRoot
$templateDir = Join-Path $kitDir "templates"
if (-not (Test-Path -LiteralPath $templateDir)) {
    throw "Folder templates tidak ditemukan di: $templateDir"
}

$files = @("KONSTITUSI.md", "PROJECT.md", "SPESIFIKASI.md", "ROADMAP.md", "KEPUTUSAN.md", "SESI.md", "AGENTS.md", "PROMPT.md")
foreach ($f in $files) {
    $src = Join-Path $templateDir $f
    if (-not (Test-Path -LiteralPath $src)) {
        throw "Template tidak ditemukan: $src"
    }
}

# --- Siapkan folder tujuan --------------------------------------------------
if (-not (Test-Path -LiteralPath $Lokasi)) {
    New-Item -ItemType Directory -Path $Lokasi -Force | Out-Null
}
$lokasiFull = (Resolve-Path -LiteralPath $Lokasi).Path
$tujuan = Join-Path $lokasiFull $Nama

if (Test-Path -LiteralPath $tujuan) {
    $isFolder = (Get-Item -LiteralPath $tujuan).PSIsContainer
    if (-not $isFolder) {
        throw "Sudah ada FILE dengan nama itu (bukan folder): $tujuan"
    }
    $existing = @(Get-ChildItem -LiteralPath $tujuan -Force)
    if (($existing.Count -gt 0) -and (-not $Force)) {
        throw "Folder sudah ada dan tidak kosong: $tujuan`nGunakan -Force untuk menyalin ulang template (file bernama sama akan ditimpa)."
    }
    Write-Host "Folder sudah ada: $tujuan (template akan ditimpa)" -ForegroundColor Yellow
} else {
    New-Item -ItemType Directory -Path $tujuan | Out-Null
}

# --- Salin template (UTF-8 tanpa BOM, ganti placeholder nama) ---------------
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
Write-Host "Menyalin template ke: $tujuan"
foreach ($f in $files) {
    $src = Join-Path $templateDir $f
    $dst = Join-Path $tujuan $f
    $content = Get-Content -LiteralPath $src -Raw -Encoding UTF8
    $content = $content.Replace("<Nama Proyek>", $Nama)
    [System.IO.File]::WriteAllText($dst, $content, $utf8NoBom)
    Write-Host "  + $f"
}

# --- Salin .gitignore awal (jangan timpa yang sudah ada) ---------------------
$gitignoreSrc = Join-Path $templateDir "gitignore.template"
$gitignoreDst = Join-Path $tujuan ".gitignore"
if (Test-Path -LiteralPath $gitignoreSrc) {
    if (-not (Test-Path -LiteralPath $gitignoreDst)) {
        [System.IO.File]::WriteAllText($gitignoreDst, (Get-Content -LiteralPath $gitignoreSrc -Raw -Encoding UTF8), $utf8NoBom)
        Write-Host "  + .gitignore"
    } else {
        Write-Host "  = .gitignore (sudah ada, tidak ditimpa)"
    }
}

# --- Inisialisasi git (opsional) --------------------------------------------
if (-not $TanpaGit) {
    $gitCmd = Get-Command git -ErrorAction SilentlyContinue
    if (-not $gitCmd) {
        Write-Host ""
        Write-Host "PERINGATAN: git tidak ditemukan di PATH. Inisialisasi git dilewati." -ForegroundColor Yellow
        Write-Host "Setelah git terpasang, jalankan di folder proyek:"
        Write-Host "  git init ; git add -A ; git commit -m `"chore: fondasi proyek`""
    } else {
        if (-not (Test-Path -LiteralPath (Join-Path $tujuan ".git"))) {
            & git -C $tujuan init | Out-Null
        }
        & git -C $tujuan add -A

        $userName = (& git config user.name) 2>$null
        $userEmail = (& git config user.email) 2>$null

        if ([string]::IsNullOrWhiteSpace($userName) -or [string]::IsNullOrWhiteSpace($userEmail)) {
            Write-Host ""
            Write-Host "PERINGATAN: identitas git (user.name / user.email) belum diatur. Commit awal dilewati." -ForegroundColor Yellow
            Write-Host "Atur sekali:  git config --global user.name `"Nama Kamu`" ; git config --global user.email `"email@kamu`""
            Write-Host "Lalu di folder proyek:  git commit -m `"chore: fondasi proyek`""
        } else {
            & git -C $tujuan commit -m "chore: fondasi proyek (template alur)" | Out-Null
            if ($LASTEXITCODE -ne 0) {
                Write-Host "PERINGATAN: commit awal gagal. Cek output git di atas." -ForegroundColor Yellow
            } else {
                Write-Host "Repo git dibuat + commit awal berhasil." -ForegroundColor Green
            }
        }
    }
}

# --- Penutup ----------------------------------------------------------------
Write-Host ""
Write-Host "SELESAI. Proyek ada di: $tujuan" -ForegroundColor Green
Write-Host ""
Write-Host "Langkah berikutnya:"
Write-Host "  1. Buka folder proyek di editor / coding agent."
Write-Host "  2. Isi PROJECT.md dan tinjau/setujui KONSTITUSI.md (Fase 1 di ALUR-PENGEMBANGAN.md)."
Write-Host "  3. Tulis SPESIFIKASI.md untuk fitur pertama (Fase 2), lalu susun ROADMAP.md (Fase 4)."
Write-Host "  4. Salin prompt dari PROMPT.md (23 prompt) untuk memulai sesi."
Write-Host "  5. Minta AI membaca: AGENTS.md, KONSTITUSI.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, SESI.md"
