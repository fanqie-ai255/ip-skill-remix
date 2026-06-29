$ErrorActionPreference = "Stop"

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

function Assert-True {
  param(
    [bool] $Condition,
    [string] $Message
  )

  if (-not $Condition) {
    throw $Message
  }
}

function Assert-File {
  param([string] $RelativePath)
  $path = Join-Path $root $RelativePath
  Assert-True (Test-Path -LiteralPath $path) "missing file: $RelativePath"
}

function Read-Text {
  param([string] $RelativePath)
  $path = Join-Path $root $RelativePath
  return Get-Content -LiteralPath $path -Raw -Encoding UTF8
}

Assert-File "README.md"
Assert-File "workflow.md"
Assert-File "templates\role-profile-template.md"
Assert-File "templates\asset-structure-template.md"
Assert-File "templates\skill-remix-checklist.md"
Assert-File "docs\privacy-boundary.md"
Assert-File "docs\qa-checklist.md"

$readme = Read-Text "README.md"
$workflow = Read-Text "workflow.md"
$privacy = Read-Text "docs\privacy-boundary.md"

Assert-True ($readme.Contains("IP Skill Remix")) "README missing project title"
Assert-True ($readme.Contains("https://github.com/helloianneo/ian-xiaohei-illustrations")) "README missing source Skill link"
Assert-True ($workflow.Contains("阶段 1：拆原版 Skill")) "workflow missing stage 1"
Assert-True ($workflow.Contains("阶段 6：安装与维护")) "workflow missing stage 6"
Assert-True ($privacy.Contains("不公开")) "privacy boundary missing non-public section"
Assert-True ($privacy.Contains("个人 IP 标准图")) "privacy boundary missing private asset warning"

$imageExtensions = @(".png", ".jpg", ".jpeg", ".webp")
$imageFiles = Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction SilentlyContinue | Where-Object {
  $imageExtensions -contains $_.Extension.ToLowerInvariant()
}
Assert-True ($imageFiles.Count -eq 0) "public method package should not include image assets"

$allText = Get-ChildItem -LiteralPath $root -Recurse -File -Filter "*.md" | Where-Object {
  $_.FullName -notlike (Join-Path $root "tests\*")
} | ForEach-Object {
  Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
}
$joined = [string]::Join("`n", $allText)
$privateId = "fan" + "qie"
$privateSourcePath = "E:\05codex\02项目\" + $privateId + "-ip-illustrations"
$privateAssetPath = "assets/" + $privateId + "-reference"
Assert-True (-not $joined.Contains($privateSourcePath)) "public package should not expose private source path"
Assert-True (-not $joined.Contains($privateAssetPath)) "public package should not expose private reference asset paths"

Write-Output "validate-public-ip-method: PASS"

