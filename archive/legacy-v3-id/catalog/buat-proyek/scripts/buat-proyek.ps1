<#
.SYNOPSIS
  Membuat folder proyek baru dari template skill buat-proyek.

.DESCRIPTION
  Mengunduh template (AGENTS.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, SESI.md,
  gitignore.template) dari URL GitHub di source.txt (atau folder lokal), lalu
  menyalinnya ke folder proyek baru, mengganti placeholder <Nama Proyek>, dan
  (opsional) inisialisasi git beserta commit awal.

  Urutan sumber template:
    1. -Sumber (URL http/https atau folder lokal yang berisi templates/)
    2. source.txt di folder skill (URL GitHub raw)
    3. cache lokal (cache\templates) bila unduhan gagal
    4. templates\ di folder skill (fallback offline)

.PARAMETER Nama
  Nama proyek / nama folder proyek baru. Wajib.

.PARAMETER Lokasi
  Folder induk tempat proyek akan dibuat. Default: folder aktif saat ini.

.PARAMETER TanpaGit
  Lewati inisialisasi git dan commit awal.

.PARAMETER Force
  Izinkan menyalin template ke folder yang sudah ada (template ditimpa; .gitignore tidak ditimpa).

.PARAMETER Sumber
  Override sumber template: URL (http/https) ke folder skill atau folder lokal.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\buat-proyek.ps1 -Nama TokoOnline -Lokasi "D:\Projects"

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\buat-proyek.ps1 -Nama CatatanHarian -TanpaGit
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Nama,

    [string]$Lokasi = ".",

    [switch]$TanpaGit,

    [switch]$Force,

    [string]$Sumber = ""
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

# --- Lokasi skill & daftar template ----------------------------------------
$skillDir = Split-Path -Parent $PSScriptRoot
$localTemplateDir = Join-Path $skillDir "templates"
$cacheDir = Join-Path $skillDir "cache\templates"
$sourceFile = Join-Path $skillDir "source.txt"

$files = @("AGENTS.md", "PROJECT.md", "ROADMAP.md", "KEPUTUSAN.md", "SESI.md", "gitignore.template")

function Read-TemplatesFromDir {
    param([string]$Dir)
    $result = @{}
    foreach ($f in $files) {
        $p = Join-Path $Dir $f
        if (-not (Test-Path -LiteralPath $p)) {
            throw "Template tidak ditemukan: $p"
        }
        $result[$f] = [string](Get-Content -LiteralPath $p -Raw -Encoding UTF8)
    }
    return $result
}

function Get-SourceSetting {
    if (-not [string]::IsNullOrWhiteSpace($Sumber)) {
        return $Sumber.Trim()
    }
    if (Test-Path -LiteralPath $sourceFile) {
        $lines = Get-Content -LiteralPath $sourceFile -Encoding UTF8
        foreach ($line in $lines) {
            $t = [string]$line
            $t = $t.Trim()
            if ($t.Length -eq 0) { continue }
            if ($t.StartsWith("#")) { continue }
            if ($t.StartsWith("GANTI-")) { continue }
            return $t
        }
    }
    return ""
}

# --- Ambil template (GitHub -> cache -> lokal) ------------------------------
$source = Get-SourceSetting
$templates = $null
$sourceLabel = ""

if ($source -match '^https?://') {
    $base = $source.TrimEnd('/')
    $remote = @{}
    $ok = $false
    try {
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        } catch { }
        $wc = New-Object System.Net.WebClient
        $wc.Encoding = [System.Text.Encoding]::UTF8
        try {
            foreach ($f in $files) {
                $url = "$base/templates/$f"
                $text = [string]($wc.DownloadString($url))
                if ([string]::IsNullOrWhiteSpace($text)) {
                    throw "File kosong: $url"
                }
                $remote[$f] = $text
            }
        } finally {
            $wc.Dispose()
        }
        $ok = $true
    } catch {
        Write-Host "PERINGATAN: gagal mengunduh template dari $base ($($_.Exception.Message))." -ForegroundColor Yellow
    }

    if ($ok) {
        $templates = $remote
        $sourceLabel = "GitHub/HTTP: $base"
        try {
            if (-not (Test-Path -LiteralPath $cacheDir)) {
                New-Item -ItemType Directory -Path $cacheDir -Force | Out-Null
            }
            $utf8Cache = New-Object System.Text.UTF8Encoding($false)
            foreach ($f in $files) {
                [System.IO.File]::WriteAllText((Join-Path $cacheDir $f), [string]$remote[$f], $utf8Cache)
            }
        } catch {
            Write-Host "PERINGATAN: gagal menyimpan cache: $($_.Exception.Message)" -ForegroundColor Yellow
        }
    } elseif (Test-Path -LiteralPath $cacheDir) {
        try {
            $templates = Read-TemplatesFromDir -Dir $cacheDir
            $sourceLabel = "cache lokal: $cacheDir"
            Write-Host "Memakai cache template terakhir." -ForegroundColor Yellow
        } catch {
            Write-Host "PERINGATAN: cache tidak valid: $($_.Exception.Message)" -ForegroundColor Yellow
            $templates = $null
        }
    }
} elseif (-not [string]::IsNullOrWhiteSpace($source)) {
    $dir = $source
    $sub = Join-Path $dir "templates"
    if (Test-Path -LiteralPath $sub) { $dir = $sub }
    $templates = Read-TemplatesFromDir -Dir $dir
    $sourceLabel = "folder lokal: $dir"
}

if ($null -eq $templates) {
    $templates = Read-TemplatesFromDir -Dir $localTemplateDir
    $sourceLabel = "template lokal (fallback): $localTemplateDir"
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
Write-Host "Sumber template : $sourceLabel"
Write-Host "Menyalin template ke: $tujuan"
foreach ($f in $files) {
    if ($f -eq "gitignore.template") { continue }
    $dst = Join-Path $tujuan $f
    $content = ([string]$templates[$f]).Replace("<Nama Proyek>", $Nama)
    [System.IO.File]::WriteAllText($dst, $content, $utf8NoBom)
    Write-Host "  + $f"
}

$gitignoreDst = Join-Path $tujuan ".gitignore"
if (-not (Test-Path -LiteralPath $gitignoreDst)) {
    [System.IO.File]::WriteAllText($gitignoreDst, [string]$templates["gitignore.template"], $utf8NoBom)
    Write-Host "  + .gitignore"
} else {
    Write-Host "  = .gitignore (sudah ada, tidak ditimpa)"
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
Write-Host "  2. Isi PROJECT.md (Fase 1) dan setujui bersama pengguna."
Write-Host "  3. Susun ROADMAP.md (tugas kecil + perintah verifikasi)."
Write-Host "  4. Minta AI membaca: AGENTS.md, PROJECT.md, ROADMAP.md, KEPUTUSAN.md, SESI.md"
