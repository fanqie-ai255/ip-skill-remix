param(
  [Parameter(Mandatory = $true)]
  [string] $SkillPath
)

$ErrorActionPreference = "Stop"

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
  $path = Join-Path $SkillPath $RelativePath
  Assert-True (Test-Path -LiteralPath $path) "missing generated file: $RelativePath"
}

function Read-Text {
  param([string] $RelativePath)
  Get-Content -LiteralPath (Join-Path $SkillPath $RelativePath) -Raw -Encoding UTF8
}

Assert-True (Test-Path -LiteralPath $SkillPath) "generated skill path is missing"

Assert-File "SKILL.md"
Assert-File "agents\openai.yaml"
Assert-File "references\style-dna.md"
Assert-File "references\ip-profile.md"
Assert-File "references\composition-patterns.md"
Assert-File "references\prompt-template.md"
Assert-File "references\qa-checklist.md"
Assert-File "assets\ip-reference\README.md"
Assert-File "assets\expression-set\README.md"
Assert-File "assets\ip-examples\README.md"
Assert-File "assets\inherited-examples\README.md"

$skill = Read-Text "SKILL.md"
$ip = Read-Text "references\ip-profile.md"
$prompt = Read-Text "references\prompt-template.md"
$qa = Read-Text "references\qa-checklist.md"

Assert-True ($skill.Contains("name: lizi-ip-illustrations")) "generated SKILL frontmatter name is wrong"
Assert-True ($skill.Contains("Lizi Student")) "generated Skill should contain target IP name"
Assert-True ($skill.Contains("shot list")) "generated Skill should preserve shot list workflow"
Assert-True ($skill.Contains("PNG")) "generated Skill should require PNG output"
Assert-True ($skill.Contains("SVG")) "generated Skill should forbid fake SVG delivery"
Assert-True ($skill.Contains("HTML")) "generated Skill should forbid fake HTML delivery"
Assert-True ($skill.Contains("Canvas")) "generated Skill should forbid fake Canvas delivery"
Assert-True ($skill.Contains("references/style-dna.md")) "generated Skill should reference style DNA"
Assert-True ($skill.Contains("references/ip-profile.md")) "generated Skill should reference IP profile"
Assert-True ($skill.Contains("references/qa-checklist.md")) "generated Skill should reference QA"
Assert-True ($ip.Contains("source character")) "generated IP profile should forbid source character"
Assert-True ($prompt.Contains("Do not draw the source character")) "generated prompt should forbid source character"
Assert-True ($qa.Contains("source character")) "generated QA should check source character removal"

$allText = Get-ChildItem -LiteralPath $SkillPath -Recurse -File -Include *.md,*.yaml,*.yml | ForEach-Object {
  Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
}
$joined = [string]::Join("`n", $allText)
$privateId = "fan" + "qie"
$privateChineseId = ([string][char]0x756A) + ([string][char]0x8304)

Assert-True (-not $joined.Contains("E:\05codex")) "generated public sample must not expose local project paths"
Assert-True (-not $joined.Contains("C:\Users")) "generated public sample must not expose user paths"
Assert-True (-not $joined.Contains($privateId)) "generated public sample must not contain private identifier"
Assert-True (-not $joined.Contains($privateChineseId)) "generated public sample must not contain private Chinese IP"

$imageExtensions = @(".png", ".jpg", ".jpeg", ".webp")
$imageFiles = Get-ChildItem -LiteralPath $SkillPath -Recurse -File | Where-Object {
  $imageExtensions -contains $_.Extension.ToLowerInvariant()
}
Assert-True ($imageFiles.Count -eq 0) "generated public sample must not include real image assets"

Write-Output "validate-generated-skill-structure: PASS"
