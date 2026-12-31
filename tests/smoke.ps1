<#
.SYNOPSIS
  Offline smoke tests for the new-project kit (Windows PowerShell 5.1 compatible).

.DESCRIPTION
  Validates that PowerShell scripts are ASCII-only, catalog/index.json is valid and every
  listed file exists, templates contain the <Project Name> placeholder, and the project
  generator works offline from local templates (creation, placeholder replacement,
  -Force behavior, .gitignore preservation, invalid name rejection, -Source handling).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\tests\smoke.ps1
#>
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$powerShellExe = [System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName
$powerShellArgs = @("-NoProfile")
if ([System.Environment]::OSVersion.Platform -eq [System.PlatformID]::Win32NT) {
    $powerShellArgs += @("-ExecutionPolicy", "Bypass")
}
$catalogDir = Join-Path (Join-Path $root "catalog") "new-project"
$generator = Join-Path (Join-Path $catalogDir "scripts") "new-project.ps1"
$failures = 0

function Check {
    param([string]$Label, [bool]$Condition)
    if ($Condition) {
        Write-Host ("PASS  " + $Label) -ForegroundColor Green
    } else {
        Write-Host ("FAIL  " + $Label) -ForegroundColor Red
        $script:failures = $script:failures + 1
    }
}

function Invoke-Generator {
    param(
        [string[]]$Arguments,
        [string]$ScriptPath = $generator
    )
    $previous = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        & $powerShellExe @powerShellArgs -File $ScriptPath @Arguments 2>$null | Out-Null
        return $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
}

# 1. Scripts must be ASCII-only (PowerShell 5.1 reads BOM-less scripts as ANSI) --
foreach ($rel in @("install.ps1", "catalog\new-project\scripts\new-project.ps1", "tests\smoke.ps1")) {
    $path = Join-Path $root $rel
    $text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
    Check ("ASCII-only: " + $rel) (-not ($text -match '[^\x00-\x7F]'))
}

# 2. catalog/index.json is valid and every listed file exists --------------------
$indexOk = $false
$packageVersion = ""
$noDuplicateFiles = $false
try {
    $index = Get-Content -LiteralPath (Join-Path (Join-Path $root "catalog") "index.json") -Raw -Encoding UTF8 | ConvertFrom-Json
    $skillName = [string]$index.skills[0].name
    $packageVersion = [string]$index.skills[0].version
    $listedFiles = @($index.skills[0].files)
    $uniqueFiles = @($listedFiles | Select-Object -Unique)
    $noDuplicateFiles = ($listedFiles.Count -eq $uniqueFiles.Count)
    $missing = @()
$skillDir = Join-Path (Join-Path $root "catalog") $skillName
    foreach ($f in $index.skills[0].files) {
        if (-not (Test-Path -LiteralPath (Join-Path $skillDir ($f -replace "/", [System.IO.Path]::DirectorySeparatorChar)))) { $missing += $f }
    }
    $indexOk = ($skillName -eq "new-project") -and ($missing.Count -eq 0) -and $noDuplicateFiles -and ($packageVersion -eq "1.1.0")
} catch {
    $indexOk = $false
}
Check "catalog/index.json valid, v1.1.0, unique, and all listed files exist" $indexOk
$guideFiles = @("guides/README.md", "guides/project-profiles.md", "guides/architecture-review.md", "guides/quality-assurance.md", "guides/local-model-optimization.md", "guides/benchmarking.md", "guides/agent-orchestration.md", "guides/project-intelligence.md", "guides/continuous-improvement.md", "guides/adaptive-discovery.md", "guides/outcome-driven-planning.md", "guides/platform-dependency-planning.md", "guides/lifecycle-project-intelligence.md", "guides/profiles/README.md", "guides/profiles/game.md", "guides/profiles/website-content.md", "guides/profiles/web-app-saas.md", "guides/profiles/commerce-operations.md", "guides/profiles/desktop-mobile.md", "guides/profiles/automation-backend.md")
$guidesOk = $true
foreach ($f in $guideFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $catalogDir ($f.Replace("/", [System.IO.Path]::DirectorySeparatorChar))))) { $guidesOk = $false }
}
Check "catalog includes all specialist guides" $guidesOk
Check "repository README exists" (Test-Path -LiteralPath (Join-Path $root "README.md"))
$communityDocs = @("CHANGELOG.md", "CONTRIBUTING.md", "SECURITY.md", "CODE_OF_CONDUCT.md", ".github\\PULL_REQUEST_TEMPLATE.md", ".github\\ISSUE_TEMPLATE\\bug_report.yml")
$communityDocsOk = $true
foreach ($doc in $communityDocs) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $doc))) { $communityDocsOk = $false }
}
Check "open-source contribution and policy documents exist" $communityDocsOk
Check "agent behavior scenario matrix covers inquiry, small, large, and continuation" ((Test-Path -LiteralPath (Join-Path $root "tests/agent-scenarios.md")) -and (([System.IO.File]::ReadAllText((Join-Path $root "tests/agent-scenarios.md")).Contains("A1 - General question")) -and ([System.IO.File]::ReadAllText((Join-Path $root "tests/agent-scenarios.md")).Contains("A4 - Continue existing project"))))
$skillText = [System.IO.File]::ReadAllText((Join-Path $catalogDir "SKILL.md"), [System.Text.Encoding]::UTF8)
Check "Agent Skills metadata name matches the lowercase folder name" ($skillText -match "(?m)^name: new-project$")
Check "core skill is concise (under 8 KB (8000 bytes))" (([System.IO.File]::ReadAllBytes((Join-Path $catalogDir "SKILL.md"))).Length -lt 8000)
Check "core skill classifies intent before project creation and requires absolute workspace" (($skillText.IndexOf("## 1. Classify intent") -lt $skillText.IndexOf("## 4. Create a project safely")) -and $skillText.Contains("absolute workspace path"))
$referencesAllGuides = $true
foreach ($guide in @("adaptive-discovery.md", "outcome-driven-planning.md", "platform-dependency-planning.md", "lifecycle-project-intelligence.md", "quality-assurance.md", "agent-orchestration.md", "local-model-optimization.md")) {
    if (-not $skillText.Contains($guide)) { $referencesAllGuides = $false }
}
Check "core skill references the workflow guides" $referencesAllGuides
$indonesianTriggers = @("buat proyek baru", "buat project baru", "mulai proyek", "mulai project", "bikin project", "inisialisasi proyek", "siapkan project")
$indonesianTriggersOk = $true
foreach ($phrase in $indonesianTriggers) {
    if (-not $skillText.Contains($phrase)) { $indonesianTriggersOk = $false }
}
Check "core skill includes Indonesian project-start trigger phrases" $indonesianTriggersOk

# 3. Templates exist and contain the placeholder --------------------------------
$templates = @("AGENTS.md", "PROJECT.md", "ROADMAP.md", "DECISIONS.md", "SESSION.md")
foreach ($t in $templates) {
    $p = Join-Path (Join-Path $catalogDir "templates") $t
    $exists = Test-Path -LiteralPath $p
    $hasPlaceholder = $exists -and ([System.IO.File]::ReadAllText($p, [System.Text.Encoding]::UTF8).Contains("<Project Name>"))
    Check ("template has placeholder: " + $t) ($exists -and $hasPlaceholder)
}
Check "template exists: gitignore.template" (Test-Path -LiteralPath (Join-Path $catalogDir "templates/gitignore.template"))

# 4. Generator behavior in a temporary folder ------------------------------------
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("new-project-smoke-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
try {
    $defaultLocalCode = Invoke-Generator @("-Name", "DefaultLocalApp", "-Location", $tempRoot)
    Check "bundled templates take precedence over a mutable source.txt URL" (($defaultLocalCode -eq 0) -and (Test-Path -LiteralPath (Join-Path (Join-Path $tempRoot "DefaultLocalApp") "SESSION.md")))
    $code = Invoke-Generator @("-Name", "SmokeApp", "-Location", $tempRoot, "-Source", $catalogDir)
    $proj = Join-Path $tempRoot "SmokeApp"
    Check "create project from skill folder source (exit 0)" ($code -eq 0)
    $expected = @("AGENTS.md", "PROJECT.md", "ROADMAP.md", "DECISIONS.md", "SESSION.md", ".gitignore")
    $allExist = $true
    foreach ($f in $expected) { if (-not (Test-Path -LiteralPath (Join-Path $proj $f))) { $allExist = $false } }
    Check "project contains 5 templates + .gitignore" $allExist
    Check "Git is not initialized by default" (-not (Test-Path -LiteralPath (Join-Path $proj ".git")))
    $codeGitConflict = Invoke-Generator @("-Name", "GitConflict", "-Location", $tempRoot, "-Git", "-NoGit", "-Source", $catalogDir)
    Check "conflicting -Git and -NoGit options rejected" ($codeGitConflict -ne 0)

    if (Get-Command git -ErrorAction SilentlyContinue) {
        $codeGit = Invoke-Generator @("-Name", "SmokeGit", "-Location", $tempRoot, "-Git", "-Source", $catalogDir)
        $gitDir = Join-Path (Join-Path $tempRoot "SmokeGit") ".git"
        Check "explicit -Git initializes a repository" (($codeGit -eq 0) -and (Test-Path -LiteralPath $gitDir))

        # Existing repositories must keep their Git metadata and staged changes.
        $protectedGit = Join-Path $tempRoot "ProtectedGit"
        New-Item -ItemType Directory -Path $protectedGit | Out-Null
        & git -C $protectedGit init | Out-Null
        $gitInitCode = $LASTEXITCODE
        & git -C $protectedGit config user.name "Smoke Test"
        & git -C $protectedGit config user.email "smoke@example.invalid"
        $stagedFile = Join-Path $protectedGit "user-staged.txt"
        [System.IO.File]::WriteAllText($stagedFile, "keep staged")
        & git -C $protectedGit add -- user-staged.txt
        $stagedBefore = @(& git -C $protectedGit diff --cached --name-only)
        $protectedCode = Invoke-Generator @("-Name", "ProtectedGit", "-Location", $tempRoot, "-Git", "-Force", "-Source", $catalogDir)
        $stagedAfter = @(& git -C $protectedGit diff --cached --name-only)
        $gitRoot = (& git -C $protectedGit rev-parse --show-toplevel)
        $normalizedGitRoot = [System.IO.Path]::GetFullPath($gitRoot.Trim())
        $normalizedProtectedGit = [System.IO.Path]::GetFullPath($protectedGit)
        $sameGitRoot = [string]::Equals($normalizedGitRoot, $normalizedProtectedGit, [System.StringComparison]::OrdinalIgnoreCase)
        $gitStatePreserved = ($gitInitCode -eq 0) -and ($protectedCode -eq 0) -and
            (Test-Path -LiteralPath (Join-Path $protectedGit ".git")) -and
            $sameGitRoot -and
            ($stagedBefore.Count -eq 1) -and ($stagedAfter.Count -eq 1) -and
            ($stagedAfter[0] -eq "user-staged.txt")
        Check "-Git -Force preserves existing repository and staged changes" $gitStatePreserved
    } else {
        Write-Host "SKIP  explicit -Git test (Git is not installed)" -ForegroundColor Yellow
    }

    $placeholderLeft = $false
    foreach ($t in $templates) {
        $txt = [System.IO.File]::ReadAllText((Join-Path $proj $t), [System.Text.Encoding]::UTF8)
        if ($txt.Contains("<Project Name>")) { $placeholderLeft = $true }
    }
    Check "placeholder <Project Name> replaced" (-not $placeholderLeft)

    $titleOk = $true
    foreach ($t in $templates) {
        $first = (Get-Content -LiteralPath (Join-Path $proj $t) -Encoding UTF8 -TotalCount 1)
        if ($first -notmatch 'SmokeApp') { $titleOk = $false }
    }
    Check "project name present in every title" $titleOk

    $bytes = [System.IO.File]::ReadAllBytes((Join-Path $proj "PROJECT.md"))
    $hasBom = ($bytes.Length -ge 3) -and ($bytes[0] -eq 0xEF) -and ($bytes[1] -eq 0xBB) -and ($bytes[2] -eq 0xBF)
    Check "output files are UTF-8 without BOM" (-not $hasBom)

    $codeExisting = Invoke-Generator @("-Name", "SmokeApp", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir)
    Check "non-empty folder rejected without -Force" ($codeExisting -ne 0)

    Add-Content -LiteralPath (Join-Path $proj ".gitignore") -Value "# keep-me"
    $projectBeforeForce = [System.IO.File]::ReadAllText((Join-Path $proj "PROJECT.md"), [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText((Join-Path $proj "PROJECT.md"), "user-authored project data")
    $codeForce = Invoke-Generator @("-Name", "SmokeApp", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir, "-Force")
    $gi = [System.IO.File]::ReadAllText((Join-Path $proj ".gitignore"), [System.Text.Encoding]::UTF8)
    $projectBackups = @(Get-ChildItem -LiteralPath (Join-Path $proj ".ideatch-backups") -Recurse -File -ErrorAction SilentlyContinue)
    $userProjectBackup = $false
    foreach ($backup in $projectBackups) { if ([System.IO.File]::ReadAllText($backup.FullName, [System.Text.Encoding]::UTF8) -ceq "user-authored project data") { $userProjectBackup = $true } }
    Check "-Force backs up user-authored documents before overwrite and keeps .gitignore" (($codeForce -eq 0) -and $gi.Contains("# keep-me") -and $userProjectBackup)

    $codeReserved = Invoke-Generator @("-Name", "CON", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir)
    Check "reserved Windows name rejected" ($codeReserved -ne 0)
    $codeWindowsInvalid = Invoke-Generator @("-Name", "a:b*c?", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir)
    Check "Windows-invalid filename characters rejected on every OS" ($codeWindowsInvalid -ne 0)
    $codeRelativeLocation = Invoke-Generator @("-Name", "RelativeLocation", "-Location", ".", "-NoGit", "-Source", $catalogDir)
    Check "relative project locations rejected" ($codeRelativeLocation -ne 0)
    $skillInternalLocation = Join-Path $catalogDir "skill-output"
    $codeSkillInternal = Invoke-Generator @("-Name", "UnsafeNested", "-Location", $skillInternalLocation, "-NoGit", "-Source", $catalogDir)
    Check "project location inside skill folder rejected" ($codeSkillInternal -ne 0)

    $codePathLike = Invoke-Generator @("-Name", "..\\Outside", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir)
    Check "path-like project name rejected" ($codePathLike -ne 0)

    $sentinel = Join-Path $proj "user-notes.txt"
    [System.IO.File]::WriteAllText($sentinel, "preserve me")
    $codeExistingProtected = Invoke-Generator @("-Name", "SmokeApp", "-Location", $tempRoot, "-NoGit", "-Source", $catalogDir)
    $sentinelPreserved = (Test-Path -LiteralPath $sentinel) -and ([System.IO.File]::ReadAllText($sentinel) -eq "preserve me")
    Check "existing user file preserved when generation is rejected" (($codeExistingProtected -ne 0) -and $sentinelPreserved)

    $codeTpl = Invoke-Generator @("-Name", "SmokeTpl", "-Location", $tempRoot, "-NoGit", "-Source", (Join-Path $catalogDir "templates"))
    Check "source may point directly to templates folder" (($codeTpl -eq 0) -and (Test-Path -LiteralPath (Join-Path (Join-Path $tempRoot "SmokeTpl") "SESSION.md")))


    # Exercise remote download using a deterministic local HTTP server.
    $httpSkill = Join-Path $tempRoot "http-skill"
    New-Item -ItemType Directory -Path $httpSkill | Out-Null
    Copy-Item -Path (Join-Path $catalogDir "*") -Destination $httpSkill -Recurse -Force
    $httpGenerator = Join-Path (Join-Path $httpSkill "scripts") "new-project.ps1"
    $httpSourceFile = Join-Path $httpSkill "source.txt"
    $tcpProbe = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 0)
    $tcpProbe.Start()
    $httpPort = ([System.Net.IPEndPoint]$tcpProbe.LocalEndpoint).Port
    $tcpProbe.Stop()
    $httpJob = Start-Job -ArgumentList $httpPort, (Join-Path $catalogDir "templates"), 6 -ScriptBlock {
        param($port, $templatePath, $requestCount)
        $server = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, [int]$port)
        $server.Start()
        Write-Output "READY"
        try {
            for ($requestIndex = 0; $requestIndex -lt [int]$requestCount; $requestIndex++) {
                $client = $server.AcceptTcpClient()
                try {
                    $stream = $client.GetStream()
                    $buffer = New-Object byte[] 4096
                    $read = $stream.Read($buffer, 0, $buffer.Length)
                    $requestLine = [System.Text.Encoding]::ASCII.GetString($buffer, 0, $read).Split("`r`n")[0]
                    $requestPath = ($requestLine -split " ")[1].TrimStart("/")
                    $fileName = [System.IO.Path]::GetFileName($requestPath)
                    $filePath = Join-Path $templatePath $fileName
                    if (Test-Path -LiteralPath $filePath) {
                        $body = [System.IO.File]::ReadAllBytes($filePath)
                        $status = "200 OK"
                    } else {
                        $body = [System.Text.Encoding]::UTF8.GetBytes("not found")
                        $status = "404 Not Found"
                    }
                    $headers = "HTTP/1.1 $status`r`nContent-Type: text/plain; charset=utf-8`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
                    $headerBytes = [System.Text.Encoding]::ASCII.GetBytes($headers)
                    $stream.Write($headerBytes, 0, $headerBytes.Length)
                    $stream.Write($body, 0, $body.Length)
                    $stream.Flush()
                } finally {
                    $client.Close()
                }
            }
        } finally {
            $server.Stop()
        }
    }
    $httpReady = $false
    for ($wait = 0; $wait -lt 50; $wait++) {
        $jobOutput = @(Receive-Job -Job $httpJob -Keep)
        if ($jobOutput -contains "READY") { $httpReady = $true; break }
        Start-Sleep -Milliseconds 100
    }
    [System.IO.File]::WriteAllText($httpSourceFile, "http://127.0.0.1:$httpPort`n", (New-Object System.Text.UTF8Encoding($false)))
    $httpCode = -1
    if ($httpReady) {
        $httpCode = Invoke-Generator -Arguments @("-Name", "HttpDownloadApp", "-Location", $tempRoot, "-Source", ("http://127.0.0.1:" + $httpPort)) -ScriptPath $httpGenerator
    }
    $httpProject = Join-Path $tempRoot "HttpDownloadApp"
    Check "generator downloads all templates over HTTP" (($httpReady) -and ($httpCode -eq 0) -and (Test-Path -LiteralPath (Join-Path $httpProject "SESSION.md")))
    Wait-Job -Job $httpJob -Timeout 5 | Out-Null
    if ($httpJob.State -eq "Running") { Stop-Job -Job $httpJob }
    Remove-Job -Job $httpJob -Force

    # A failed remote source should use a valid cache, then bundled templates.
    $fallbackSkill = Join-Path $tempRoot "fallback-skill"
    New-Item -ItemType Directory -Path $fallbackSkill | Out-Null
    Copy-Item -Path (Join-Path $catalogDir "*") -Destination $fallbackSkill -Recurse -Force
    $fallbackGenerator = Join-Path (Join-Path $fallbackSkill "scripts") "new-project.ps1"
    $fallbackBundled = Join-Path $fallbackSkill "templates"
    $fallbackBundledBackup = Join-Path $fallbackSkill "templates-disabled"
    Move-Item -LiteralPath $fallbackBundled -Destination $fallbackBundledBackup
    $fallbackSourceFile = Join-Path $fallbackSkill "source.txt"
    $fallbackUrl = "http://127.0.0.1:1/unreachable"
    [System.IO.File]::WriteAllText($fallbackSourceFile, $fallbackUrl + "`n", (New-Object System.Text.UTF8Encoding($false)))
    $fallbackCache = Join-Path (Join-Path $fallbackSkill "cache") "templates"
    New-Item -ItemType Directory -Path $fallbackCache -Force | Out-Null
    Copy-Item -Path (Join-Path (Join-Path $catalogDir "templates") "*") -Destination $fallbackCache -Force
    [System.IO.File]::WriteAllText((Join-Path $fallbackCache ".source-url"), $fallbackUrl + "`n", (New-Object System.Text.UTF8Encoding($false)))
    $cacheCode = Invoke-Generator -Arguments @("-Name", "CacheFallbackApp", "-Location", $tempRoot) -ScriptPath $fallbackGenerator
    Check "generator uses cache only when its source URL matches" (($cacheCode -eq 0) -and (Test-Path -LiteralPath (Join-Path (Join-Path $tempRoot "CacheFallbackApp") "SESSION.md")))
    $explicitMismatchCode = Invoke-Generator -Arguments @("-Name", "ExplicitSourceFailure", "-Location", $tempRoot, "-Source", "http://127.0.0.1:1/different") -ScriptPath $fallbackGenerator
    Check "failed explicit source exits with error instead of using stale cache" ($explicitMismatchCode -ne 0)
    Remove-Item -LiteralPath $fallbackCache -Recurse -Force
    Move-Item -LiteralPath $fallbackBundledBackup -Destination $fallbackBundled
    $bundledCode = Invoke-Generator -Arguments @("-Name", "BundledFallbackApp", "-Location", $tempRoot) -ScriptPath $fallbackGenerator
    Check "generator falls back to bundled templates when cache is unavailable" (($bundledCode -eq 0) -and (Test-Path -LiteralPath (Join-Path (Join-Path $tempRoot "BundledFallbackApp") "SESSION.md")))

    $emptyTemplateSource = Join-Path $tempRoot "empty-template-source"
    New-Item -ItemType Directory -Path $emptyTemplateSource | Out-Null
    foreach ($f in @("AGENTS.md", "PROJECT.md", "ROADMAP.md", "DECISIONS.md", "SESSION.md", "gitignore.template")) {
        Copy-Item -LiteralPath (Join-Path (Join-Path $catalogDir "templates") $f) -Destination $emptyTemplateSource
    }
    [System.IO.File]::WriteAllText((Join-Path $emptyTemplateSource "PROJECT.md"), "")
    $emptyTemplateProject = Join-Path $tempRoot "EmptyTemplateApp"
    $emptyTemplateCode = Invoke-Generator @("-Name", "EmptyTemplateApp", "-Location", $tempRoot, "-NoGit", "-Source", $emptyTemplateSource)
    Check "empty local template rejected before project folder creation" (($emptyTemplateCode -ne 0) -and (-not (Test-Path -LiteralPath $emptyTemplateProject)))

    $protectedTemplateProject = Join-Path $tempRoot "ProtectedTemplateApp"
    New-Item -ItemType Directory -Path $protectedTemplateProject | Out-Null
    $protectedTemplateFile = Join-Path $protectedTemplateProject "PROJECT.md"
    [System.IO.File]::WriteAllText($protectedTemplateFile, "keep existing project")
    $protectedTemplateCode = Invoke-Generator @("-Name", "ProtectedTemplateApp", "-Location", $tempRoot, "-NoGit", "-Source", $emptyTemplateSource, "-Force")
    $protectedTemplateAfter = [System.IO.File]::ReadAllText($protectedTemplateFile, [System.Text.Encoding]::UTF8)
    Check "empty local template rejected before -Force can overwrite project files" (($protectedTemplateCode -ne 0) -and ($protectedTemplateAfter -ceq "keep existing project"))

    $whatIfDest = Join-Path $tempRoot "whatif-skill"
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $whatIfDest -WhatIf 2>$null | Out-Null
    $whatIfCode = $LASTEXITCODE
    Check "installer -WhatIf previews without creating destination" (($whatIfCode -eq 0) -and (-not (Test-Path -LiteralPath $whatIfDest)))

    $existingWhatIfDest = Join-Path $tempRoot "whatif-existing-skill"
    New-Item -ItemType Directory -Path $existingWhatIfDest | Out-Null
    $existingSkillFile = Join-Path $existingWhatIfDest "SKILL.md"
    $existingSentinel = Join-Path $existingWhatIfDest "user-data.txt"
    [System.IO.File]::WriteAllText($existingSkillFile, "keep old skill")
    [System.IO.File]::WriteAllText($existingSentinel, "keep user data")
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $existingWhatIfDest -WhatIf 2>$null | Out-Null
    $existingWhatIfCode = $LASTEXITCODE
    $existingSkillAfter = [System.IO.File]::ReadAllText($existingSkillFile, [System.Text.Encoding]::UTF8)
    $existingSentinelAfter = [System.IO.File]::ReadAllText($existingSentinel, [System.Text.Encoding]::UTF8)
    $existingWhatIfFiles = @(Get-ChildItem -LiteralPath $existingWhatIfDest -Force | ForEach-Object { $_.Name } | Sort-Object)
    $existingWhatIfFilesUnchanged = ($existingWhatIfFiles.Count -eq 2) -and ($existingWhatIfFiles[0] -ceq "SKILL.md") -and ($existingWhatIfFiles[1] -ceq "user-data.txt")
    Check "installer -WhatIf preserves existing files and adds no package files" (($existingWhatIfCode -eq 0) -and ($existingSkillAfter -ceq "keep old skill") -and ($existingSentinelAfter -ceq "keep user data") -and $existingWhatIfFilesUnchanged)

    $whatIfRepoUrl = "https://raw.githubusercontent.com/example/project/main/catalog/new-project"
    $whatIfRepoDest = Join-Path $tempRoot "whatif-repourl-skill"
    $sourceFile = Join-Path $catalogDir "source.txt"
    $sourceBefore = [System.IO.File]::ReadAllText($sourceFile, [System.Text.Encoding]::UTF8)
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -RepoUrl $whatIfRepoUrl -Destination $whatIfRepoDest -WhatIf 2>$null | Out-Null
    $whatIfRepoCode = $LASTEXITCODE
    $sourceAfter = [System.IO.File]::ReadAllText($sourceFile, [System.Text.Encoding]::UTF8)
    Check "installer -WhatIf leaves RepoUrl source and destination unchanged" (($whatIfRepoCode -eq 0) -and (-not (Test-Path -LiteralPath $whatIfRepoDest)) -and ($sourceBefore -ceq $sourceAfter))

    $invalidRepoUrlDest = Join-Path $tempRoot "invalid-repourl-skill"
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -RepoUrl "https://example.com:invalid/catalog/new-project" -Destination $invalidRepoUrlDest 2>$null | Out-Null
        $invalidRepoUrlCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }
    $sourceAfterInvalidRepoUrl = [System.IO.File]::ReadAllText($sourceFile, [System.Text.Encoding]::UTF8)
    Check "installer rejects malformed RepoUrl without changing source or destination" (($invalidRepoUrlCode -ne 0) -and (-not (Test-Path -LiteralPath $invalidRepoUrlDest)) -and ($sourceBefore -ceq $sourceAfterInvalidRepoUrl))

    $successfulRepoUrl = "https://raw.githubusercontent.com/hoomantch/ideatch/main/catalog/new-project"
    $successfulRepoDest = Join-Path $tempRoot "installed-with-repourl"
    $sourceBeforeSuccessfulInstall = [System.IO.File]::ReadAllText($sourceFile, [System.Text.Encoding]::UTF8)
    try {
        & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -RepoUrl $successfulRepoUrl -Destination $successfulRepoDest 2>$null | Out-Null
        $successfulRepoCode = $LASTEXITCODE
        $sourceAfterSuccessfulInstall = [System.IO.File]::ReadAllText($sourceFile, [System.Text.Encoding]::UTF8)
        $installedSource = [System.IO.File]::ReadAllText((Join-Path $successfulRepoDest "source.txt"), [System.Text.Encoding]::UTF8)
        $repoUrlSaved = $sourceAfterSuccessfulInstall.Contains($successfulRepoUrl) -and $installedSource.Contains($successfulRepoUrl)
        Check "installer -RepoUrl updates source and installs configured source" (($successfulRepoCode -eq 0) -and $repoUrlSaved -and (Test-Path -LiteralPath (Join-Path $successfulRepoDest "SKILL.md")))
    } finally {
        [System.IO.File]::WriteAllText($sourceFile, $sourceBeforeSuccessfulInstall, (New-Object System.Text.UTF8Encoding($false)))
    }

    $installDest = Join-Path $tempRoot "installed-skill"
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $installDest 2>$null | Out-Null
    $installCode = $LASTEXITCODE
    $installedPackageOk = $true
    foreach ($f in $index.skills[0].files) {
        $installedFilePath = Join-Path $installDest ($f -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $installedFilePath)) { $installedPackageOk = $false }
    }
    $installOk = ($installCode -eq 0) -and $installedPackageOk
    Check "installer copies every catalog-listed package file" $installOk
    $installedSkillPath = Join-Path $installDest "SKILL.md"
    $installedSourcePath = Join-Path $installDest "source.txt"
    [System.IO.File]::WriteAllText($installedSkillPath, "user customized skill")
    [System.IO.File]::WriteAllText($installedSourcePath, "https://example.invalid/custom-templates")
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $installDest 2>$null | Out-Null
    $modifiedInstallCode = $LASTEXITCODE
    $installerBackups = @(Get-ChildItem -LiteralPath (Join-Path $installDest ".ideatch-backups") -Recurse -File -ErrorAction SilentlyContinue)
    $customSkillBackup = $false
    $customSourceBackup = $false
    foreach ($backup in $installerBackups) {
        $backupText = [System.IO.File]::ReadAllText($backup.FullName, [System.Text.Encoding]::UTF8)
        if ($backupText -ceq "user customized skill") { $customSkillBackup = $true }
        if ($backupText -ceq "https://example.invalid/custom-templates") { $customSourceBackup = $true }
    }
    Check "installer backs up modified SKILL.md and customized source.txt before updating" (($modifiedInstallCode -eq 0) -and $customSkillBackup -and $customSourceBackup)

    $installManifestPath = Join-Path $installDest ".new-project-kit-manifest.json"
    $installManifest = Get-Content -LiteralPath $installManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $obsoleteDir = Join-Path $installDest "guides"
    $obsoleteFile = Join-Path $obsoleteDir "obsolete-managed-guide.md"
    $modifiedObsoleteFile = Join-Path $obsoleteDir "modified-obsolete-guide.md"
    [System.IO.File]::WriteAllText($obsoleteFile, "obsolete package content")
    [System.IO.File]::WriteAllText($modifiedObsoleteFile, "user modified content")
    $obsoleteOriginalHash = (Get-FileHash -LiteralPath $obsoleteFile -Algorithm SHA256).Hash
    $modifiedOriginalHash = (Get-FileHash -InputStream ([System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes("original package content"))) -Algorithm SHA256).Hash
    $installManifest.files = @($installManifest.files) + @(
        [pscustomobject]@{ path = "guides/obsolete-managed-guide.md"; sha256 = $obsoleteOriginalHash },
        [pscustomobject]@{ path = "guides/modified-obsolete-guide.md"; sha256 = $modifiedOriginalHash }
    )
    [System.IO.File]::WriteAllText($installManifestPath, ($installManifest | ConvertTo-Json -Depth 6), (New-Object System.Text.UTF8Encoding($false)))
    $unknownUserFile = Join-Path $installDest "my-local-notes.txt"
    [System.IO.File]::WriteAllText($unknownUserFile, "keep user data")
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $installDest 2>$null | Out-Null
    $updateCode = $LASTEXITCODE
    $modifiedObsoleteContent = [System.IO.File]::ReadAllText($modifiedObsoleteFile, [System.Text.Encoding]::UTF8)
    $updatedManifest = Get-Content -LiteralPath $installManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $staleWasRemoved = -not (Test-Path -LiteralPath $obsoleteFile)
    $modifiedStaleWasKept = (Test-Path -LiteralPath $modifiedObsoleteFile) -and ($modifiedObsoleteContent -ceq "user modified content")
    $unknownUserWasKept = (Test-Path -LiteralPath $unknownUserFile) -and ([System.IO.File]::ReadAllText($unknownUserFile) -ceq "keep user data")
    $manifestHasOnlyCurrentFiles = (@($updatedManifest.files).Count -eq @($index.skills[0].files).Count)
    Check "installer removes unchanged obsolete managed files and preserves user files" (($updateCode -eq 0) -and $staleWasRemoved -and $modifiedStaleWasKept -and $unknownUserWasKept -and $manifestHasOnlyCurrentFiles)

    $whatIfManagedDest = Join-Path $tempRoot "whatif-managed-update"
    New-Item -ItemType Directory -Path $whatIfManagedDest | Out-Null
    Copy-Item -LiteralPath $installManifestPath -Destination (Join-Path $whatIfManagedDest ".new-project-kit-manifest.json")
    $whatIfStaleFile = Join-Path $whatIfManagedDest "stale.md"
    [System.IO.File]::WriteAllText($whatIfStaleFile, "must remain")
    $whatIfManifestPath = Join-Path $whatIfManagedDest ".new-project-kit-manifest.json"
    $whatIfManifest = Get-Content -LiteralPath $whatIfManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
    $whatIfStaleHash = (Get-FileHash -LiteralPath $whatIfStaleFile -Algorithm SHA256).Hash
    $whatIfManifest.files = @($whatIfManifest.files) + @([pscustomobject]@{ path = "stale.md"; sha256 = $whatIfStaleHash })
    [System.IO.File]::WriteAllText($whatIfManifestPath, ($whatIfManifest | ConvertTo-Json -Depth 6), (New-Object System.Text.UTF8Encoding($false)))
    & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $whatIfManagedDest -WhatIf 2>$null | Out-Null
    $whatIfManagedCode = $LASTEXITCODE
    Check "installer -WhatIf does not remove existing destination files" (($whatIfManagedCode -eq 0) -and (Test-Path -LiteralPath $whatIfStaleFile))

    $unsafeManifestDest = Join-Path $tempRoot "unsafe-manifest-update"
    New-Item -ItemType Directory -Path $unsafeManifestDest | Out-Null
    $outsideSentinel = Join-Path $tempRoot "outside-managed-sentinel.txt"
    [System.IO.File]::WriteAllText($outsideSentinel, "must not be touched")
    $unsafeManifest = [pscustomobject]@{
        package = "new-project"
        version = "old"
        files = @([pscustomobject]@{ path = "../outside-managed-sentinel.txt"; sha256 = (Get-FileHash -LiteralPath $outsideSentinel -Algorithm SHA256).Hash })
    }
    [System.IO.File]::WriteAllText((Join-Path $unsafeManifestDest ".new-project-kit-manifest.json"), ($unsafeManifest | ConvertTo-Json -Depth 6))
    $previousUnsafeManifestPreference = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        & $powerShellExe @powerShellArgs -File (Join-Path $root "install.ps1") -Destination $unsafeManifestDest 2>$null | Out-Null
        $unsafeManifestCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previousUnsafeManifestPreference
    }
    $outsideSentinelContent = [System.IO.File]::ReadAllText($outsideSentinel, [System.Text.Encoding]::UTF8)
    Check "installer rejects traversal paths in its manifest" (($unsafeManifestCode -ne 0) -and ($outsideSentinelContent -ceq "must not be touched"))
} finally {
    if (Test-Path -LiteralPath $tempRoot) { Remove-Item -LiteralPath $tempRoot -Recurse -Force }
}

Write-Host ""
if ($failures -gt 0) {
    Write-Host ("FAILED: " + $failures + " check(s) failed.") -ForegroundColor Red
    exit 1
}
Write-Host "ALL CHECKS PASSED." -ForegroundColor Green
exit 0
