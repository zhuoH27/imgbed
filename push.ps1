# 用法：把图片放进本文件夹后运行  .\push.ps1
# 可选：.\push.ps1 -Message "更新第3章插图"
param([string]$Message = "")

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$dirty = git status --porcelain
if (-not $dirty) {
    Write-Host "没有需要推送的变更。"
    exit 0
}

git add -A
if ($Message -eq "") { $Message = "update " + (Get-Date -Format "yyyy-MM-dd HH:mm:ss") }
git commit -m $Message | Out-Null
git push origin main | Out-Null

Write-Host "`n推送完成。本次变更文件的引用链接：" -ForegroundColor Green
git diff-tree --no-commit-id --name-only -r HEAD | ForEach-Object {
    if ($_ -match '\.(png|jpg|jpeg|gif|svg|webp|bmp|ico)$') {
        Write-Host ("  ![image](https://cdn.jsdelivr.net/gh/zhuoH27/imgbed@main/{0})" -f $_)
    }
}

Write-Host "`n如果是更新已有图片，记得刷新缓存才会立刻变新图：" -ForegroundColor Yellow
Write-Host "  https://www.jsdelivr.com/tools/purge"
Write-Host "（不刷新的话，最长约 24 小时后自动更新）"
