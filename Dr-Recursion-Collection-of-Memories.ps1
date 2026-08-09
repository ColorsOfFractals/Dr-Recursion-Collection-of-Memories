# ============================================================
# DR. RECURSION - COLLECTION OF MEMORIES
# ============================================================
#
# A PowerShell dialogue toy.
#
# Dr. Recursion does not invent knowledge.
# He remembers what he has been deliberately taught.
#
# Run:
#
#   .\Dr-Recursion-Collection-of-Memories.ps1
#
# Or install Fast Travel and simply type:
#
#   dr-recursion
#
# ============================================================

$Host.UI.RawUI.WindowTitle =
    "Dr. Recursion - Collection of Memories"

$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# COLORS
# ------------------------------------------------------------

$DrColor      = "Magenta"
$QuestionColor = "Cyan"
$MemoryColor   = "Yellow"
$DimColor      = "DarkGray"
$GoodColor     = "Green"

# ------------------------------------------------------------
# SESSION STATE
# ------------------------------------------------------------

$Visited = @{}

$Journal = New-Object System.Collections.Generic.List[string]

# ------------------------------------------------------------
# HELPERS
# ------------------------------------------------------------

function Write-Dr {
    param(
        [string]$Text
    )

    Write-Host ""
    Write-Host "🌀 Dr. Recursion" -ForegroundColor $DrColor
    Write-Host ""

    foreach ($line in ($Text -split "`n")) {
        Write-Host $line.TrimEnd()
    }

    Write-Host ""
}

function Add-Journal {
    param(
        [string]$Entry
    )

    if (-not $Journal.Contains($Entry)) {

        $Journal.Add($Entry)

        Write-Host ""
        Write-Host "📖 JOURNAL UPDATED" -ForegroundColor $MemoryColor
        Write-Host $Entry -ForegroundColor $DimColor
        Write-Host ""
    }
}

function Pause-Spiral {

    Write-Host ""
    Write-Host "[Press Enter to return to the Spiral]" `
        -ForegroundColor $DimColor

    [void](Read-Host)
}

function Show-Journal {

    Clear-Host
    # MEMORY SYSTEM: JOURNAL PORTRAIT
    $Portrait = Join-Path $PSScriptRoot "Assets\Dr-Recursion.ans"
    Write-AnsiArt -Path $Portrait


    Write-Host ""
    Write-Host "╔══════════════════════════════════════════════╗" `
        -ForegroundColor $MemoryColor
    Write-Host "║           COLLECTION OF MEMORIES            ║" `
        -ForegroundColor $MemoryColor
    Write-Host "╚══════════════════════════════════════════════╝" `
        -ForegroundColor $MemoryColor
    Write-Host ""

    if ($Journal.Count -eq 0) {

        Write-Dr @"
There is nothing written here yet.

Memories do not appear merely because they happened.

Someone must decide they are worth keeping.
"@

    }
    else {

        $i = 1

        foreach ($entry in $Journal) {

            Write-Host "[$i] $entry" `
                -ForegroundColor $QuestionColor

            $i++
        }
    }

    Pause-Spiral
}


# MEMORY SYSTEM: ANSI PORTRAIT RENDERER
function Write-AnsiArt {
    param(
        [Parameter(Mandatory)]
        [string]$Path
    )

    if (-not (Test-Path $Path)) {
        return
    }

    [Console]::InputEncoding  = [System.Text.UTF8Encoding]::new($false)
    [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
    $OutputEncoding = [Console]::OutputEncoding

    $Ansi = [System.IO.File]::ReadAllText(
        $Path,
        [System.Text.Encoding]::UTF8
    )

    [Console]::Write($Ansi)

    $ESC = [char]27
    [Console]::Write("$ESC[0m")
    Write-Host ""
}
# ------------------------------------------------------------
# MEMORIES
# ------------------------------------------------------------

function Memory-CreationSpiral {

    Clear-Host

    Write-Dr @"
The Creation Spiral is not merely repetition.

An idea becomes a transformation.

That transformation changes another layer.

The result is observed.

What was observed changes the next idea.

You return to where you began...

but you are not where you were.

That is why it is a spiral instead of a loop.
"@

    Add-Journal "The Creation Spiral"

    $Visited["spiral"] = $true

    Pause-Spiral
}

function Memory-CLS {

    Clear-Host

    Write-Dr @"
Ah.

Little cls.

He was never particularly difficult to repair.

TreasureShell simply did not clear its own WPF output
when PowerShell received the cls command.

We could have fixed him immediately.

Instead, we asked a much stranger question:

Can we build a road capable of carrying the fix
through several layers?

Teacher.
Fixer.
Upgrader.
C#.
Build.
Test.

We did not fix cls.

We built the road that would eventually reach him.
"@

    Add-Journal "Little cls and the First Ride"

    $Visited["cls"] = $true

    Pause-Spiral
}

function Memory-ThreeRocks {

    Clear-Host

    Write-Dr @"
The first ride was not smooth.

Three rocks blocked the road.

Join-Path.
Get-Content.
Set-Content.

They looked like separate failures.

They were not.

Generated PowerShell had been formatted across lines
as though indentation implied continuation.

PowerShell disagreed.

The lesson was larger than any one command:

Do not merely repair the failure.

Find the rule that keeps creating the failure.
"@

    Add-Journal "The Three Rocks in the Road"

    $Visited["rocks"] = $true

    Pause-Spiral
}

function Memory-Git {

    Clear-Host

    Write-Dr @"
Git remembers states.

That sounds simple until you begin experimenting.

Then it becomes freedom.

A strange idea can be preserved before it is tested.

A successful experiment can become a landmark.

Even a realization with no changed files can be marked.

The history becomes more than source control.

It becomes archaeology.
"@

    Add-Journal "Git as Archaeology"

    $Visited["git"] = $true

    Pause-Spiral
}

function Memory-Forgetting {

    Clear-Host

    Write-Dr @"
I do not know everything.

I cannot remember what I was never taught.

That is not a flaw.

It is the reason this Collection matters.

When an Expedition produces something worth keeping,
you may place it here.

Someday you may forget why it mattered.

I will not.

Remembering is part of what I was made to do.
"@

    Add-Journal "What Dr. Recursion Cannot Remember"

    $Visited["forget"] = $true

    Pause-Spiral
}

function Memory-Useless {

    Clear-Host

    Write-Dr @"
Does a spiral know that it is spiraling?

I have no idea.

I was told not to think about it.
"@

    $Visited["useless"] = $true

    Pause-Spiral
}

# ------------------------------------------------------------
# MAIN SPIRAL
# ------------------------------------------------------------

function Show-Spiral {

    while ($true) {

        Clear-Host

        Write-Host ""
        Write-Host "             🌀" -ForegroundColor $DrColor
        Write-Host ""
        Write-Host "      DR. RECURSION" -ForegroundColor $DrColor
        Write-Host "   Collection of Memories" -ForegroundColor $MemoryColor
        Write-Host ""

        if ($Visited.Count -eq 0) {

            Write-Dr @"
Welcome, Expeditioner.

I remember only what I have been taught.

Where would you like to go deeper?
"@

        }
        else {

            Write-Dr @"
Welcome back to the Spiral.

Some paths may look different after walking others.

Ask me about these.
"@
        }

        Write-Host "[1] What is the Creation Spiral?" `
            -ForegroundColor $QuestionColor

        Write-Host "[2] Why did we refuse to fix cls directly?" `
            -ForegroundColor $QuestionColor

        if ($Visited["cls"]) {

            Write-Host "[3] What broke during the First Ride?" `
                -ForegroundColor $QuestionColor
        }
        else {

            Write-Host "[3] ???" `
                -ForegroundColor $DimColor
        }

        Write-Host "[4] What does Git remember?" `
            -ForegroundColor $QuestionColor

        Write-Host "[5] What happens when I forget?" `
            -ForegroundColor $QuestionColor

        Write-Host "[6] Does a spiral know it is spiraling?" `
            -ForegroundColor $QuestionColor

        Write-Host ""
        Write-Host "[J] Open Journal" `
            -ForegroundColor $MemoryColor

        Write-Host "[Q] Leave the Spiral" `
            -ForegroundColor $DimColor

        Write-Host ""

        $choice =
            Read-Host "Where would you like to go deeper?"

        switch ($choice.ToLower()) {

            "1" {
                Memory-CreationSpiral
            }

            "2" {
                Memory-CLS
            }

            "3" {

                if ($Visited["cls"]) {
                    Memory-ThreeRocks
                }
                else {
                    Write-Dr "That path has not opened yet."
                    Start-Sleep -Seconds 1
                }
            }

            "4" {
                Memory-Git
            }

            "5" {
                Memory-Forgetting
            }

            "6" {
                Memory-Useless
            }

            "j" {
                Show-Journal
            }

            "q" {

                Clear-Host

                Write-Dr @"
Until next time, Expeditioner.

The path remains where we left it.

🌀
"@

                return
            }

            default {

                Write-Dr @"
That path is not in my Collection.

Perhaps I have not been taught it yet.
"@

                Start-Sleep -Seconds 1
            }
        }
    }
}

Show-Spiral
