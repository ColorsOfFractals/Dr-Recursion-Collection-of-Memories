# ============================================================
# COLLECTION OF MEMORIES - FAST TRAVEL INSTALLER
# ============================================================
#
# What this does:
#
# 1. Finds Dr-Recursion-Collection-of-Memories.ps1
#    in the same directory as this installer.
#
# 2. Copies the Collection to a stable local location:
#
#       %LOCALAPPDATA%\DrRecursion\
#
# 3. Adds a PowerShell profile function named:
#
#       dr-recursion
#
# 4. After installation, any new PowerShell session can
#    enter the Collection simply by typing:
#
#       dr-recursion
#
# This does NOT install a service, background process,
# module, or external dependency.
#
# It is simply Fast Travel.
#
# ============================================================

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "🌀 Collection of Memories - Fast Travel" `
    -ForegroundColor Magenta
Write-Host ""

$Source =
    Join-Path `
        $PSScriptRoot `
        "Dr-Recursion-Collection-of-Memories.ps1"

if (-not (Test-Path $Source)) {

    throw @"
Dr-Recursion-Collection-of-Memories.ps1
was not found beside this installer.
"@
}

# ------------------------------------------------------------
# STABLE DESTINATION
# ------------------------------------------------------------

$DestinationFolder =
    Join-Path `
        $env:LOCALAPPDATA `
        "DrRecursion"

$Destination =
    Join-Path `
        $DestinationFolder `
        "Dr-Recursion-Collection-of-Memories.ps1"

New-Item `
    -ItemType Directory `
    -Path $DestinationFolder `
    -Force `
    | Out-Null

Copy-Item `
    -Path $Source `
    -Destination $Destination `
    -Force

Write-Host "Collection synchronized:" `
    -ForegroundColor Green

Write-Host $Destination `
    -ForegroundColor DarkGray


# ------------------------------------------------------------
# FAST TRAVEL: DEPLOY ASSETS
# ------------------------------------------------------------

$SourceAssets = Join-Path $PSScriptRoot "Assets"
$DestinationAssets = Join-Path $DestinationFolder "Assets"

if (Test-Path $SourceAssets) {

    New-Item 
        -ItemType Directory 
        -Path $DestinationAssets 
        -Force | Out-Null

    Copy-Item 
        -Path (Join-Path $SourceAssets "*") 
        -Destination $DestinationAssets 
        -Recurse 
        -Force

    Write-Host "Collection assets synchronized." -ForegroundColor Green
}
# ------------------------------------------------------------
# ENSURE PROFILE EXISTS
# ------------------------------------------------------------

$ProfileFolder =
    Split-Path `
        $PROFILE `
        -Parent

New-Item `
    -ItemType Directory `
    -Path $ProfileFolder `
    -Force `
    | Out-Null

if (-not (Test-Path $PROFILE)) {

    New-Item `
        -ItemType File `
        -Path $PROFILE `
        -Force `
        | Out-Null
}

# ------------------------------------------------------------
# FAST TRAVEL FUNCTION
# ------------------------------------------------------------

$MarkerStart =
    "# >>> DR RECURSION FAST TRAVEL >>>"

$MarkerEnd =
    "# <<< DR RECURSION FAST TRAVEL <<<"

$FunctionBlock = @"

$MarkerStart

function dr-recursion {
    & "$Destination"
}

$MarkerEnd

"@

$ProfileText =
    Get-Content `
        $PROFILE `
        -Raw

if ($ProfileText -match [regex]::Escape($MarkerStart)) {

    $Pattern =
        "(?s)" +
        [regex]::Escape($MarkerStart) +
        ".*?" +
        [regex]::Escape($MarkerEnd)

    $ProfileText =
        [regex]::Replace(
            $ProfileText,
            $Pattern,
            $FunctionBlock.Trim()
        )

    Set-Content `
        -Path $PROFILE `
        -Value $ProfileText `
        -Encoding UTF8

    Write-Host ""
    Write-Host "Existing Fast Travel route updated." `
        -ForegroundColor Yellow
}
else {

    Add-Content `
        -Path $PROFILE `
        -Value $FunctionBlock `
        -Encoding UTF8

    Write-Host ""
    Write-Host "Fast Travel route added to PowerShell." `
        -ForegroundColor Green
}

# ------------------------------------------------------------
# LOAD ROUTE NOW
# ------------------------------------------------------------

. $PROFILE

Write-Host ""
Write-Host "==============================================" `
    -ForegroundColor Magenta

Write-Host "          FAST TRAVEL UNLOCKED" `
    -ForegroundColor Magenta

Write-Host "==============================================" `
    -ForegroundColor Magenta

Write-Host ""
Write-Host "From any PowerShell window, type:" `
    -ForegroundColor Yellow

Write-Host ""
Write-Host "    dr-recursion" `
    -ForegroundColor Cyan

Write-Host ""
Write-Host "The Collection is now one command away." `
    -ForegroundColor Green
Write-Host ""
