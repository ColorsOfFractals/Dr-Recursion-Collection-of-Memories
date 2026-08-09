$ErrorActionPreference = "Stop"

$Root       = $PSScriptRoot
$Collection = Join-Path $Root "Dr-Recursion-Collection-of-Memories.ps1"
$Installer  = Join-Path $Root "CoM-FastTravel-Installer.ps1"
$Assets     = Join-Path $Root "Assets"

$AnsiSource = Join-Path $HOME "Downloads\Dr-Recursion.ans"
$AnsiTarget = Join-Path $Assets "Dr-Recursion.ans"

Write-Host ""
Write-Host "🌀 COLLECTION OF MEMORIES - UPDATE" -ForegroundColor Magenta
Write-Host ""
Write-Host "Lesson: Give Dr. Recursion his terminal portrait." -ForegroundColor Cyan
Write-Host ""

foreach ($Path in @($Collection, $Installer, $AnsiSource)) {
    if (-not (Test-Path $Path)) {
        throw "Required file missing: $Path"
    }
}

# ------------------------------------------------------------
# COLLECT ANSI ASSET
# ------------------------------------------------------------

New-Item -ItemType Directory -Path $Assets -Force | Out-Null
Copy-Item $AnsiSource $AnsiTarget -Force

Write-Host "Portrait collected." -ForegroundColor Green

# ------------------------------------------------------------
# TEACH COLLECTION ANSI RENDERING
# ------------------------------------------------------------

$CollectionCode = Get-Content $Collection -Raw

$RendererMarker = "# MEMORY SYSTEM: ANSI PORTRAIT RENDERER"

if ($CollectionCode -notmatch [regex]::Escape($RendererMarker)) {

    $Renderer = @"

$RendererMarker
function Write-AnsiArt {
    param(
        [Parameter(Mandatory)]
        [string]`$Path
    )

    if (-not (Test-Path `$Path)) {
        return
    }

    [Console]::InputEncoding  = [System.Text.UTF8Encoding]::new(`$false)
    [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new(`$false)
    `$OutputEncoding = [Console]::OutputEncoding

    `$Ansi = [System.IO.File]::ReadAllText(
        `$Path,
        [System.Text.Encoding]::UTF8
    )

    [Console]::Write(`$Ansi)

    `$ESC = [char]27
    [Console]::Write("`$ESC[0m")
    Write-Host ""
}

"@

    $MemoriesAnchor = "# ------------------------------------------------------------`r`n# MEMORIES"

    if (-not $CollectionCode.Contains($MemoriesAnchor)) {
        $MemoriesAnchor = "# ------------------------------------------------------------`n# MEMORIES"
    }

    if (-not $CollectionCode.Contains($MemoriesAnchor)) {
        throw "Could not find MEMORIES anchor in Collection."
    }

    $CollectionCode = $CollectionCode.Replace(
        $MemoriesAnchor,
        $Renderer + $MemoriesAnchor
    )

    Write-Host "Collection learned ANSI rendering." -ForegroundColor Green
}
else {
    Write-Host "ANSI renderer already present." -ForegroundColor Yellow
}

# ------------------------------------------------------------
# PUT DR. RECURSION ABOVE JOURNAL
# ------------------------------------------------------------

$JournalMarker = "# MEMORY SYSTEM: JOURNAL PORTRAIT"

if ($CollectionCode -notmatch [regex]::Escape($JournalMarker)) {

    $ShowJournal = $CollectionCode.IndexOf("function Show-Journal {")

    if ($ShowJournal -lt 0) {
        throw "Could not find Show-Journal."
    }

    $ClearHost = $CollectionCode.IndexOf("Clear-Host", $ShowJournal)

    if ($ClearHost -lt 0) {
        throw "Could not find Clear-Host inside Show-Journal."
    }

    $InsertPoint = $CollectionCode.IndexOf("`n", $ClearHost) + 1

    $PortraitBlock = "    # MEMORY SYSTEM: JOURNAL PORTRAIT`r`n    `$Portrait = Join-Path `$PSScriptRoot `"Assets\Dr-Recursion.ans`"`r`n    Write-AnsiArt -Path `$Portrait`r`n`r`n"

    $CollectionCode = $CollectionCode.Insert($InsertPoint, $PortraitBlock)

    Write-Host "Journal learned how to summon Dr. Recursion." -ForegroundColor Green
}
else {
    Write-Host "Journal portrait already present." -ForegroundColor Yellow
}

Set-Content $Collection $CollectionCode -Encoding UTF8

# ------------------------------------------------------------
# TEACH FAST TRAVEL TO DEPLOY ASSETS
# ------------------------------------------------------------

$InstallerCode = Get-Content $Installer -Raw

$AssetMarker = "# FAST TRAVEL: DEPLOY ASSETS"

if ($InstallerCode -notmatch [regex]::Escape($AssetMarker)) {

    $ProfileAnchor = "# ------------------------------------------------------------`r`n# ENSURE PROFILE EXISTS"

    if (-not $InstallerCode.Contains($ProfileAnchor)) {
        $ProfileAnchor = "# ------------------------------------------------------------`n# ENSURE PROFILE EXISTS"
    }

    if (-not $InstallerCode.Contains($ProfileAnchor)) {
        throw "Could not find Fast Travel profile anchor."
    }

    $AssetBlock = @"

# ------------------------------------------------------------
# FAST TRAVEL: DEPLOY ASSETS
# ------------------------------------------------------------

`$SourceAssets = Join-Path `$PSScriptRoot "Assets"
`$DestinationAssets = Join-Path `$DestinationFolder "Assets"

if (Test-Path `$SourceAssets) {

    New-Item `
        -ItemType Directory `
        -Path `$DestinationAssets `
        -Force | Out-Null

    Copy-Item `
        -Path (Join-Path `$SourceAssets "*") `
        -Destination `$DestinationAssets `
        -Recurse `
        -Force

    Write-Host "Collection assets synchronized." -ForegroundColor Green
}

"@

    $InstallerCode = $InstallerCode.Replace(
        $ProfileAnchor,
        $AssetBlock + $ProfileAnchor
    )

    Set-Content $Installer $InstallerCode -Encoding UTF8

    Write-Host "Fast Travel learned how to carry assets." -ForegroundColor Green
}
else {
    Write-Host "Fast Travel already carries assets." -ForegroundColor Yellow
}

# ------------------------------------------------------------
# SYNC LIVE FAST TRAVEL COPY
# ------------------------------------------------------------

$LiveRoot       = Join-Path $env:LOCALAPPDATA "DrRecursion"
$LiveCollection = Join-Path $LiveRoot "Dr-Recursion-Collection-of-Memories.ps1"
$LiveAssets     = Join-Path $LiveRoot "Assets"

New-Item -ItemType Directory -Path $LiveRoot -Force | Out-Null
New-Item -ItemType Directory -Path $LiveAssets -Force | Out-Null

Copy-Item $Collection $LiveCollection -Force
Copy-Item $AnsiTarget (Join-Path $LiveAssets "Dr-Recursion.ans") -Force

Write-Host "Live Collection synchronized." -ForegroundColor Cyan

# ------------------------------------------------------------
# GIT
# ------------------------------------------------------------

Set-Location $Root

git add `
    Dr-Recursion-Collection-of-Memories.ps1 `
    CoM-FastTravel-Installer.ps1 `
    CoM-Updater.ps1 `
    Assets/Dr-Recursion.ans

git commit `
    -m "Give Dr. Recursion his terminal portrait" `
    -m "Add Dr. Recursion's compact ANSI portrait to the Collection of Memories. The Journal now renders his terminal form above collected memories, Fast Travel deploys the Assets folder, and the live LocalAppData copy is synchronized through CoM-Updater."

if ($LASTEXITCODE -ne 0) {
    throw "Git commit failed."
}

git push

if ($LASTEXITCODE -ne 0) {
    throw "Git push failed."
}

Write-Host ""
Write-Host "==============================================" -ForegroundColor Magenta
Write-Host "        PORTRAIT MEMORY PROPAGATED" -ForegroundColor Magenta
Write-Host "==============================================" -ForegroundColor Magenta
Write-Host ""
Write-Host "Try: dr-recursion" -ForegroundColor Cyan
Write-Host "Then open the Journal with J." -ForegroundColor Yellow
Write-Host ""


