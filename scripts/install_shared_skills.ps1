[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string[]]$Name,
    [switch]$Global,
    [switch]$List
)

$ErrorActionPreference = 'Stop'
$catalog = @{
    'unslop' = @{ Repository = 'heydamir/unslop'; Skill = 'unslop' }
    'logo-design' = @{ Repository = 'kaankiziltug/logo-design-skill'; Skill = '' }
    'pixelfx' = @{ Repository = 'patch-gg/pixelfx'; Skill = 'pixelfx' }
    '100x-engineer' = @{ Repository = 'DeadInternetStudios/100x-engineer-skill'; Skill = '' }
    'video-explainer' = @{ Repository = 'petergyang/video-explainer'; Skill = 'video-explainer' }
    'sprite-stacking' = @{ Repository = 'danielwh2/sprite-stacking'; Skill = 'sprite-stacking' }
    'fast-anything' = @{ Repository = 'EL4CTEO/fast-anything'; Skill = 'fast-anything' }
    'hyperframes' = @{ Repository = 'heygen-com/hyperframes'; Skill = 'hyperframes' }
    'hallmark' = @{ Repository = 'nutlope/hallmark'; Skill = '' }
    'hue' = @{ Repository = 'dominikmartn/hue'; Skill = 'hue' }
    'interface-design' = @{ Repository = 'Dammyjay93/interface-design'; Skill = 'interface-design' }
    'better-typography' = @{ Repository = 'jakubkrehel/skills'; Skill = 'better-typography' }
    'extract-design-md' = @{ Repository = 'google-labs-code/stitch-skills'; Skill = 'stitch::extract-design-md' }
    'shadcn' = @{ Repository = 'shadcn-ui/ui'; Skill = 'shadcn' }
}

foreach ($item in $Name) {
    if (-not $catalog.ContainsKey($item)) {
        throw "Unknown skill '$item'. Available: $(($catalog.Keys | Sort-Object) -join ', ')"
    }
}

$npx = Get-Command npx.cmd -ErrorAction SilentlyContinue
if (-not $npx) {
    $npx = Get-Command npx -ErrorAction Stop
}
$env:DISABLE_TELEMETRY = '1'

foreach ($item in $Name) {
    $entry = $catalog[$item]
    $arguments = @('skills', 'add', $entry.Repository)
    if ($List) {
        $arguments += '--list'
    } else {
        if ($entry.Skill) {
            $arguments += @('--skill', $entry.Skill)
        }
        $arguments += @('--agent', 'codex', 'claude-code')
        if ($Global) {
            $arguments += '--global'
        }
    }
    & $npx.Source @arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Skill command failed for '$item' (exit code $LASTEXITCODE)."
    }
}
