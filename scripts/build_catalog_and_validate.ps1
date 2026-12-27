<#
.SYNOPSIS
    Builds prompts/straw_hat_10_prompts.json from all 10 Straw Hat episode READMEs
    and validates repo structure, markdown links, and optical POV prompt guardrails.
    Compatible with Windows PowerShell 5.1.
#>

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$Episodes = @(
    @{ number = 1;  id = '01_luffy';   folder = 'luffy_going_merry'; member = 'Monkey D. Luffy';    role = 'Captain';       ship = 'Going Merry (Pre-Timeskip)'; eyeHeightCm = 172 }
    @{ number = 2;  id = '02_zoro';    folder = '02_zoro';           member = 'Roronoa Zoro';       role = 'Swordsman';     ship = 'Going Merry / Thriller Bark / Thousand Sunny'; eyeHeightCm = 178 }
    @{ number = 3;  id = '03_nami';    folder = '03_nami';           member = 'Nami';               role = 'Navigator';     ship = 'Going Merry / Thousand Sunny'; eyeHeightCm = 169 }
    @{ number = 4;  id = '04_usopp';   folder = '04_usopp';          member = 'Usopp (Sogeking)';   role = 'Sniper';        ship = 'Going Merry / Enies Lobby'; eyeHeightCm = 174 }
    @{ number = 5;  id = '05_sanji';   folder = '05_sanji';          member = 'Vinsmoke Sanji';     role = 'Cook';          ship = 'Baratie / Going Merry / Thousand Sunny'; eyeHeightCm = 177 }
    @{ number = 6;  id = '06_chopper'; folder = '06_chopper';        member = 'Tony Tony Chopper';  role = 'Doctor';        ship = 'Drum Island / Thousand Sunny'; eyeHeightCm = 90 }
    @{ number = 7;  id = '07_robin';   folder = '07_robin';          member = 'Nico Robin';         role = 'Archaeologist'; ship = 'Skypiea / Enies Lobby / Thousand Sunny'; eyeHeightCm = 188 }
    @{ number = 8;  id = '08_franky';  folder = '08_franky';         member = 'Franky';             role = 'Shipwright';    ship = 'Water 7 / Thousand Sunny'; eyeHeightCm = 230 }
    @{ number = 9;  id = '09_brook';   folder = '09_brook';          member = 'Brook';              role = 'Musician';      ship = 'Florian Triangle / Thousand Sunny'; eyeHeightCm = 270 }
    @{ number = 10; id = '10_jinbe';   folder = '10_jinbe';          member = 'Jinbe';              role = 'Helmsman';      ship = 'Fish-Man Island / Whole Cake / Thousand Sunny'; eyeHeightCm = 301 }
)

$Errors = New-Object System.Collections.Generic.List[string]
$CatalogEpisodes = New-Object System.Collections.Generic.List[object]
$TotalSlides = 0
$ExistingImages = 0
$NeedsRemakeCount = 0
$PendingRenderCount = 0

foreach ($ep in $Episodes) {
    $epDir = Join-Path $RepoRoot $ep.folder
    $readmePath = Join-Path $epDir 'README.md'

    if (-not (Test-Path $readmePath)) {
        $Errors.Add("Missing episode README: $readmePath")
        continue
    }

    $content = [System.IO.File]::ReadAllText($readmePath, [System.Text.Encoding]::UTF8)

    # Extract TikTok overlay lines: "1. **Slide 1:** `...`"
    $overlayMap = @{}
    $overlayMatches = [regex]::Matches($content, '(?m)^\d+\.\s+\*\*Slide\s+(\d+):\*\*\s+`([^`]+)`')
    foreach ($om in $overlayMatches) {
        $overlayMap[[int]$om.Groups[1].Value] = $om.Groups[2].Value
    }

    # Extract slide sections: "### Slide 01 — Title (`filename.jpg`)" followed by prompt blockquote "> ..."
    $slidePattern = '(?ms)^###\s+Slide\s+(\d+)\s+[—-]\s+(.+?)\(`([^`]+\.jpg)`\)[^\r\n]*\r?\n(.*?)(?=^###\s+Slide\s+\d+|^##\s+\d+\.|\z)'
    $slideMatches = [regex]::Matches($content, $slidePattern)

    if ($slideMatches.Count -lt 8) {
        $Errors.Add("Episode $($ep.id) expected at least 8 slides, found $($slideMatches.Count)")
    }

    $slidesList = New-Object System.Collections.Generic.List[object]
    foreach ($sm in $slideMatches) {
        $slideNum = [int]$sm.Groups[1].Value
        $slideTitle = $sm.Groups[2].Value.Trim()
        $fileName = $sm.Groups[3].Value.Trim()
        $slideBody = $sm.Groups[4].Value

        $promptMatch = [regex]::Match($slideBody, '(?m)^\s*>\s+(.+)$')
        if (-not $promptMatch.Success) {
            $Errors.Add("Missing v2 prompt blockquote in $($ep.id) Slide $slideNum")
            continue
        }
        $promptText = $promptMatch.Groups[1].Value.Trim()

        # Optical & Style Guardrail Linter
        if ($promptText -notmatch '9:16 vertical') {
            $Errors.Add("$($ep.id) Slide $slideNum missing '9:16 vertical'")
        }
        if ($promptText -notmatch '35mm anamorphic') {
            $Errors.Add("$($ep.id) Slide $slideNum missing '35mm anamorphic'")
        }
        if ($promptText -notmatch 'First-Person POV') {
            $Errors.Add("$($ep.id) Slide $slideNum missing 'First-Person POV'")
        }
        if ($promptText -notmatch 'no watermarks') {
            $Errors.Add("$($ep.id) Slide $slideNum missing 'no watermarks'")
        }
        if ($promptText.Length -lt 350) {
            $Errors.Add("$($ep.id) Slide $slideNum prompt looks too short ($($promptText.Length) chars)")
        }

        $imgFullPath = Join-Path $epDir $fileName
        $hasImage = Test-Path $imgFullPath
        $status = 'pending_render'
        if ($hasImage) {
            $ExistingImages++
            $status = 'rendered_v2'
        } else {
            $PendingRenderCount++
        }

        $tiktokText = ''
        if ($overlayMap.ContainsKey($slideNum)) {
            $tiktokText = $overlayMap[$slideNum]
        } else {
            $Errors.Add("Missing TikTok overlay text in $($ep.id) Slide $slideNum")
        }

        $slidesList.Add([ordered]@{
            slideNumber   = $slideNum
            title         = $slideTitle
            fileName      = $fileName
            relativePath  = "$($ep.folder)/$fileName"
            status        = $status
            tiktokOverlay = $tiktokText
            promptV2      = $promptText
        })
        $TotalSlides++
    }

    $CatalogEpisodes.Add([ordered]@{
        episodeNumber = $ep.number
        id            = $ep.id
        member        = $ep.member
        role          = $ep.role
        ship          = $ep.ship
        eyeHeightCm   = $ep.eyeHeightCm
        folder        = $ep.folder
        slides        = $slidesList
    })
}

# Write JSON catalog first so link validation can verify it on clean runs
$promptsDir = Join-Path $RepoRoot 'prompts'
if (-not (Test-Path $promptsDir)) {
    New-Item -ItemType Directory -Path $promptsDir | Out-Null
}
$catalogObj = [ordered]@{
    schemaVersion = '2.0'
    series        = 'Series 1 — One Piece: 10 Straw Hat Pirates Live-Action POV'
    styleRef      = 'luffy_style_test/2_cinematic.jpg'
    styleName     = 'Hollywood Live-Action Cinematic (#2) — 35mm Anamorphic 9:16'
    generatedAt   = (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz')
    summary       = [ordered]@{
        totalEpisodes      = $CatalogEpisodes.Count
        totalSlides        = $TotalSlides
        renderedV2Images   = $ExistingImages
        needsRemakeV2      = $NeedsRemakeCount
        pendingNewRender   = $PendingRenderCount
    }
    episodes      = $CatalogEpisodes
}

$jsonPath = Join-Path $promptsDir 'straw_hat_10_prompts.json'
$jsonOutput = $catalogObj | ConvertTo-Json -Depth 8
[System.IO.File]::WriteAllText($jsonPath, $jsonOutput, $Utf8NoBom)

$jsPath = Join-Path $promptsDir 'straw_hat_10_prompts.js'
$jsOutput = "window.STRAW_HAT_CATALOG = $jsonOutput;`n"
[System.IO.File]::WriteAllText($jsPath, $jsOutput, $Utf8NoBom)

# Validate all relative Markdown links across the repository
$mdFiles = Get-ChildItem -Path $RepoRoot -Recurse -Filter '*.md' | Where-Object { $_.FullName -notmatch '\\\.git\\' }
$checkedLinks = 0
foreach ($md in $mdFiles) {
    $text = [System.IO.File]::ReadAllText($md.FullName, [System.Text.Encoding]::UTF8)
    # Strip fenced code blocks before checking links
    $cleanText = [regex]::Replace($text, '(?ms)```.*?```', '')
    $linkMatches = [regex]::Matches($cleanText, '!?\[[^\]]*\]\(([^)]+)\)')
    foreach ($lm in $linkMatches) {
        $rawTarget = $lm.Groups[1].Value.Trim()
        if ($rawTarget -match '^(https?://|mailto:|#)') { continue }
        $cleanTarget = ($rawTarget -split '#')[0]
        if ([string]::IsNullOrWhiteSpace($cleanTarget)) { continue }

        $resolved = Join-Path $md.DirectoryName $cleanTarget
        $checkedLinks++
        if (-not (Test-Path $resolved)) {
            $Errors.Add("Broken link in $($md.FullName): $rawTarget -> $resolved")
        }
    }
}

Write-Host "=== VALIDATION SUMMARY ==="
Write-Host "Episodes parsed   : $($CatalogEpisodes.Count) / 10"
Write-Host "Total slides      : $TotalSlides / 80"
Write-Host "Rendered v2 imgs  : $ExistingImages (needs_remake_v2: $NeedsRemakeCount)"
Write-Host "Pending new render: $PendingRenderCount"
Write-Host "Markdown links OK : $checkedLinks checked"
Write-Host "Catalog saved to  : $jsonPath"

if ($Errors.Count -gt 0) {
    Write-Host ""
    Write-Host "=== ERRORS FOUND ($($Errors.Count)) ==="
    foreach ($err in $Errors) {
        Write-Host " - $err"
    }
    exit 1
}

Write-Host ""
Write-Host "ALL CHECKS PASSED WITH ZERO ERRORS!"
exit 0
