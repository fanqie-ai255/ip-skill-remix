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
  Get-Content -LiteralPath (Join-Path $root $RelativePath) -Raw -Encoding UTF8
}

Assert-File "SKILL.md"
Assert-File "agents\openai.yaml"
Assert-File "docs\xiaohei-skill-deconstruction-template.md"
Assert-File "docs\xiaohei-skill-deconstruction-example.md"
Assert-File "docs\generated-skill-structure.md"
Assert-File "templates\personal-ip-skill-template.md"
Assert-File "templates\references\style-dna-template.md"
Assert-File "templates\references\ip-profile-template.md"
Assert-File "templates\references\composition-patterns-template.md"
Assert-File "templates\references\prompt-template-template.md"
Assert-File "templates\references\qa-checklist-template.md"
Assert-File "evals\test-prompts.md"
Assert-File "scripts\New-PersonalIpSkillSample.ps1"
Assert-File "tests\validate-generated-skill-structure.ps1"

$skill = Read-Text "SKILL.md"
$template = Read-Text "templates\personal-ip-skill-template.md"
$deconstruction = Read-Text "docs\xiaohei-skill-deconstruction-template.md"
$evals = Read-Text "evals\test-prompts.md"

Assert-True ($skill.Contains("name: ip-skill-remix")) "package SKILL name is missing"
Assert-True ($skill.Contains("Source Skill folder")) "package Skill must request source Skill"
Assert-True ($skill.Contains("Target IP profile")) "package Skill must request target IP profile"
Assert-True ($skill.Contains("Inherit")) "package Skill must use inherit/replace/adapt/remove migration"
Assert-True ($template.Contains("{{IP_NAME}}")) "personal Skill template must expose IP placeholder"
Assert-True ($template.Contains("references/style-dna.md")) "personal Skill template must reference style DNA"
Assert-True ($template.Contains("PNG")) "personal Skill template must require PNG output"
Assert-True ($template.Contains("SVG")) "personal Skill template must forbid fake SVG delivery"
Assert-True ($template.Contains("HTML")) "personal Skill template must forbid fake HTML delivery"
Assert-True ($template.Contains("Canvas")) "personal Skill template must forbid fake Canvas delivery"
Assert-True ($deconstruction.Contains("Inherit / Replace / Adapt / Remove")) "deconstruction template must include migration decision table"
Assert-True ($evals.Contains("Lizi Student")) "eval prompts should include sanitized target IP"

$allText = Get-ChildItem -LiteralPath $root -Recurse -File -Include *.md,*.yaml,*.yml,*.ps1 | Where-Object {
  $_.FullName -notlike (Join-Path $root "tests\*")
} | ForEach-Object {
  Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
}
$joined = [string]::Join("`n", $allText)

$privateId = "fan" + "qie"
$privateSourcePath = "E:\05codex\02项目\" + $privateId + "-ip-illustrations"
$privateAssetPath = "assets/" + $privateId + "-reference"
$privateUserHome = "C:\Users\" + "95139"

Assert-True (-not $joined.Contains($privateSourcePath)) "package must not expose private source path"
Assert-True (-not $joined.Contains($privateAssetPath)) "package must not expose private asset path"
Assert-True (-not $joined.Contains($privateUserHome)) "package must not expose user home path"

Write-Output "validate-remix-package: PASS"
