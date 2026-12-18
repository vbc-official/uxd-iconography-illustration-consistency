<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-iconography-illustration-consistency.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-iconography-illustration-consistency'
)

$ErrorActionPreference = 'Stop'
$SkillId = '295'
$SkillSlug = 'uxd-iconography-illustration-consistency'
$RepoUrl = 'https://github.com/vbc-official/uxd-iconography-illustration-consistency.git'

$RequiredInputs = @(
    @{ Field = 'Icon Library / Style'; Detail = 'Base set (Lucide, Phosphor, Heroicons, Tabler, or custom) and style (outline, duotone, solid).' },
    @{ Field = 'UI Size Tiers'; Detail = 'Standard icon sizes used in the product (e.g., 16px inline, 20px buttons/nav, 24px headers).' },
    @{ Field = 'Brand Visual Tone'; Detail = 'Geometric/sharp vs. friendly/rounded, affecting cap, join, and corner-radius rules.' },
    @{ Field = 'Illustration Contexts'; Detail = 'Where spot illustrations appear (empty states, 404s, onboarding cards, feature banners).' }
)
$Checklist = @(
    '24x24px master icon grid and keyline template with stroke/cap/radius rules.',
    'Icon sizing and text-pairing token table (16px, 20px, 24px).',
    'UI illustration style guide with dark-mode color mapping.',
    'SVG hygiene & accessibility checklist (currentColor, aria-hidden vs. aria-label, SVGO optimization).'
)

$WorkflowSteps = @(
    @{ Step = 'Define the Master Grid & Optical Keylines'; Actions = @('Standardize on a 24x24px (or 20x20px) master artboard with a 2px live-area padding (20x20px active zone inside 24x24px).', 'Use keyline guides (circle, square, vertical/horizontal rectangles) so wide, tall, and round icons share equal optical mass.') },
    @{ Step = 'Lock Stroke, Cap, Join, and Radius Rules'; Actions = @('Set a consistent stroke weight (e.g., 1.5px at 16-20px, 2px at 24px) and consistent stroke-linecap/linejoin (round vs. square).', 'Align horizontal and vertical strokes to whole pixel coordinates to avoid sub-pixel anti-aliasing blur.') },
    @{ Step = 'Standardize Sizing Tiers & Text Alignment'; Actions = @('Map icon sizes to typography tiers (e.g., 16px icon for 14px body/buttons, 20px icon for 16px nav/inputs, 24px for standalone header actions).', 'Vertically center icons against text cap-height/x-height and apply currentColor so icons inherit semantic text tokens.') },
    @{ Step = 'Define Illustration Palette & Theme Rules'; Actions = @('Limit UI illustrations to 2-3 brand/neutral semantic colors so they adapt cleanly to dark mode and never clash with status alerts.', 'Keep illustrations clean SVG vectors (< 15-30KB) without embedded raster bitmaps or hardcoded text.') },
    @{ Step = 'Audit Accessibility & SVG Hygiene'; Actions = @('Mark decorative icons (paired with visible text) aria-hidden=''true''; require descriptive aria-label or <title> on standalone icon-only buttons.', 'Strip unnecessary editor metadata, hidden layers, and inline fixed fills from exported SVGs.') }
)
$Rules = @(
    'Optical Padding Rule: Maintain >= 2px clear padding inside a 24x24px viewBox (20x20px max artwork).',
    'Stroke-to-Size Ratio: 1.5px stroke for 16-20px icons; 1.75px-2px stroke for 24px icons; never scale strokes non-uniformly.',
    'Icon-Only Accessibility: Any interactive icon without visible text MUST have an accessible name (aria-label) and >= 44x44px tap target.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Consistent Icon Grids, Stroke Weights, and UI Illustration Rules'
            Category = 'UI/UX & Design Systems'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
