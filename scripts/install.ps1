<#
.SYNOPSIS
    Installs (or uninstalls) Marvel skills into Claude Code, Codex, Antigravity, and T3 Code
    via directory junctions so edits in D:\Marvels\skills sync immediately across all tools.
.EXAMPLE
    .\scripts\install.ps1
    .\scripts\install.ps1 -Target claude,codex
    .\scripts\install.ps1 -Uninstall
#>
[CmdletBinding()]
param(
    [ValidateSet("all", "claude", "codex", "antigravity", "t3")]
    [string[]]$Target = @("all"),

    [switch]$Uninstall,

    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsSource = Join-Path $RepoRoot "skills"

if (-not (Test-Path $SkillsSource)) {
    throw "Skills directory not found at $SkillsSource"
}

$SkillDirs = Get-ChildItem -Path $SkillsSource -Directory

# Standard user-level skill discovery paths on Windows
$TargetMap = [ordered]@{
    claude      = @(Join-Path $HOME ".claude\skills")
    codex       = @(Join-Path $HOME ".agents\skills")
    antigravity = @(
        (Join-Path $HOME ".gemini\antigravity\skills"),
        (Join-Path $HOME ".gemini\config\skills")
    )
    t3          = @(Join-Path $HOME ".t3\skills")
}

$SelectedTargets = if ($Target -contains "all") {
    $TargetMap.Keys
} else {
    $Target | Select-Object -Unique
}

foreach ($Tool in $SelectedTargets) {
    foreach ($DestRoot in $TargetMap[$Tool]) {
    Write-Host "`n[$Tool] -> $DestRoot" -ForegroundColor Cyan

    if (-not $Uninstall -and -not (Test-Path $DestRoot)) {
        if ($DryRun) {
            Write-Host "  [DryRun] Would create directory: $DestRoot"
        } else {
            New-Item -ItemType Directory -Force -Path $DestRoot | Out-Null
        }
    }

    foreach ($Skill in $SkillDirs) {
        $LinkPath = Join-Path $DestRoot $Skill.Name

        if ($Uninstall) {
            if (Test-Path $LinkPath) {
                if ($DryRun) {
                    Write-Host "  [DryRun] Would remove: $LinkPath"
                } else {
                    # Remove junction safely without touching target files
                    cmd /c rmdir "$LinkPath" | Out-Null
                    Write-Host "  Removed: $($Skill.Name)" -ForegroundColor Yellow
                }
            } else {
                Write-Host "  Not installed: $($Skill.Name)" -ForegroundColor DarkGray
            }
            continue
        }

        if (Test-Path $LinkPath) {
            $Item = Get-Item -Force $LinkPath
            if ($Item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                if ($DryRun) {
                    Write-Host "  [DryRun] Would refresh junction: $LinkPath -> $($Skill.FullName)"
                } else {
                    cmd /c rmdir "$LinkPath" | Out-Null
                    New-Item -ItemType Junction -Path $LinkPath -Target $Skill.FullName | Out-Null
                    Write-Host "  Updated: $($Skill.Name)" -ForegroundColor Green
                }
            } else {
                Write-Warning "  Skipping $($Skill.Name): non-link directory already exists at $LinkPath"
            }
        } else {
            if ($DryRun) {
                Write-Host "  [DryRun] Would link: $LinkPath -> $($Skill.FullName)"
            } else {
                New-Item -ItemType Junction -Path $LinkPath -Target $Skill.FullName | Out-Null
                Write-Host "  Linked: $($Skill.Name)" -ForegroundColor Green
            }
        }
    }
    }
}

Write-Host "`nDone. Restart or open a new session in each tool to pick up the Marvel skills." -ForegroundColor Cyan
