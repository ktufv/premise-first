<#
.SYNOPSIS
  把 premise-first skill 安装到各 AI 工具的 skills 目录（Windows）。
.EXAMPLE
  .\scripts\install.ps1                      # 安装到全部支持的工具（用户级）
  .\scripts\install.ps1 claude,codex         # 只装指定的
  .\scripts\install.ps1 all -Project         # 装到当前项目的各工具目录
  .\scripts\install.ps1 workbuddy -Force     # 覆盖已有安装（默认先备份）
.NOTES
  目标：claude / codex / antigravity / antigravity-legacy / deepseek / workbuddy / universal / all
  universal = ~/.agents/skills，Codex、DeepSeek Harness、反重力（项目级）共用。
  已有同名 skill 时默认改名备份为 premise-first.bak-<时间戳>，不直接删除。
#>
param(
    [string[]]$Targets = @('all'),
    [switch]$Project,
    [string]$ProjectPath = '.',
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot '..\skills\premise-first'
if (-not (Test-Path (Join-Path $src 'SKILL.md'))) {
    throw "找不到 skill 源文件：$src\SKILL.md（请在解压后的仓库根目录运行本脚本）"
}

$globalMap = [ordered]@{
    'claude'             = Join-Path $HOME '.claude\skills'
    'codex'              = Join-Path $HOME '.agents\skills'
    'antigravity'        = Join-Path $HOME '.gemini\config\skills'
    'antigravity-legacy' = Join-Path $HOME '.gemini\antigravity\skills'
    'deepseek'           = Join-Path $HOME '.dsh\skills'
    'workbuddy'          = Join-Path $HOME '.workbuddy\skills'
    'universal'          = Join-Path $HOME '.agents\skills'
}
$projectMap = [ordered]@{
    'claude'             = '.claude\skills'
    'codex'              = '.agents\skills'
    'antigravity'        = '.agents\skills'
    'antigravity-legacy' = '.agent\skills'
    'deepseek'           = '.dsh\skills'
    'workbuddy'          = '.workbuddy\skills'
    'universal'          = '.agents\skills'
}
$verifyHint = @{
    'claude'      = 'Claude Code 里输入 /skills 查看，或直接 /premise-first 调用'
    'codex'       = 'Codex 里输入 /skills 查看，或 $premise-first 调用'
    'antigravity' = '反重力里新开对话，输入 /premise-first 调用（CLI 可 /skills reload）'
    'deepseek'    = 'DeepSeek Harness 输入框输入 /premise-first 调用'
    'workbuddy'   = '重启 WorkBuddy 后在「专家·技能·连接器 > 技能 > 已安装」里确认；也可改用界面「上传技能」导入 premise-first-skill.zip'
}

if ($Targets -contains 'all') {
    $Targets = @('claude', 'codex', 'antigravity', 'deepseek', 'workbuddy')
}
$map = if ($Project) { $projectMap } else { $globalMap }
$done = @{}
foreach ($t in $Targets) {
    $key = $t.ToLowerInvariant()
    if (-not $map.Contains($key)) {
        Write-Warning "未知目标：$t（可选：$($map.Keys -join ', '), all），跳过"
        continue
    }
    $destRoot = $map[$key]
    if ($Project) { $destRoot = Join-Path (Resolve-Path $ProjectPath) $destRoot }
    $dest = Join-Path $destRoot 'premise-first'
    if ($done.ContainsKey($dest)) {
        Write-Host "[$key] 与已安装目标共用目录，跳过重复拷贝：$dest"
        continue
    }
    $done[$dest] = $true
    New-Item -ItemType Directory -Force -Path $destRoot | Out-Null
    if (Test-Path $dest) {
        if ($Force) {
            Remove-Item $dest -Recurse -Force
        } else {
            $bak = "$dest.bak-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
            Move-Item $dest $bak
            Write-Host "[$key] 已有安装已备份到：$bak"
        }
    }
    Copy-Item $src $dest -Recurse
    Write-Host "[$key] 已安装 -> $dest"
    if ($verifyHint.ContainsKey($key)) { Write-Host "       验证：$($verifyHint[$key])" }
}
Write-Host '完成。'
