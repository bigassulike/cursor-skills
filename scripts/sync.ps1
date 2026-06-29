<#
.SYNOPSIS
    将本仓库 projects/<project>/<skill>/ 下的技能同步到本机 Cursor 个人技能目录。

.DESCRIPTION
    遍历 projects/ 下每个项目文件夹（以 _ 开头的会被跳过，如 _template），
    把每个技能文件夹复制到 ~/.cursor/skills/<skill>。
    可选 -Codex 同时同步到 ~/.codex/skills/。

.EXAMPLE
    pwsh ./scripts/sync.ps1
    pwsh ./scripts/sync.ps1 -Codex
    pwsh ./scripts/sync.ps1 -DryRun
#>
param(
    [switch]$Codex,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$projectsDir = Join-Path $repoRoot 'projects'

if (-not (Test-Path $projectsDir)) {
    throw "找不到 projects 目录: $projectsDir"
}

$home = [Environment]::GetFolderPath('UserProfile')
$targets = @(Join-Path $home '.cursor\skills')
if ($Codex) { $targets += (Join-Path $home '.codex\skills') }

foreach ($t in $targets) {
    if (-not (Test-Path $t)) {
        Write-Host "创建目录: $t"
        if (-not $DryRun) { New-Item -ItemType Directory -Path $t -Force | Out-Null }
    }
}

$count = 0
Get-ChildItem -Path $projectsDir -Directory | Where-Object { $_.Name -notlike '_*' } | ForEach-Object {
    $project = $_.Name
    Get-ChildItem -Path $_.FullName -Directory | ForEach-Object {
        $skillDir = $_.FullName
        $skill = $_.Name
        foreach ($t in $targets) {
            $dest = Join-Path $t $skill
            Write-Host ("[{0}] {1}  ->  {2}" -f $project, $skill, $dest)
            if (-not $DryRun) {
                if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
                Copy-Item -Recurse -Force $skillDir $dest
            }
            $count++
        }
    }
}

Write-Host ""
Write-Host ("完成，共同步 {0} 个技能副本。重启 Cursor 后即可在 Customize -> Skills 看到。" -f $count)
if ($DryRun) { Write-Host "（这是 -DryRun 预演，未实际写入）" }
