param(
  [Parameter(Mandatory = $true)]
  [string] $OutputRoot,

  [string] $SkillName = "lizi-ip-illustrations"
)

$ErrorActionPreference = "Stop"

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$packageRoot = Split-Path -Parent $scriptRoot
$outputDir = Join-Path $OutputRoot $SkillName
$skillInvoke = '$' + $SkillName

if (Test-Path -LiteralPath $outputDir) {
  Remove-Item -LiteralPath $outputDir -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $outputDir "references") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $outputDir "agents") | Out-Null

$assetDirs = @(
  "assets\ip-reference",
  "assets\expression-set",
  "assets\ip-examples",
  "assets\inherited-examples"
)

foreach ($dir in $assetDirs) {
  New-Item -ItemType Directory -Force -Path (Join-Path $outputDir $dir) | Out-Null
}

$values = @{
  "{{SKILL_NAME}}" = $SkillName
  "{{IP_NAME}}" = "Lizi Student"
  "{{IP_ONE_LINE_IDENTITY}}" = "A 2.5-head young personal IP character with chestnut hair, round glasses, an off-white shirt, dark green shorts, and a tiny chestnut on the head."
  "{{IP_FIXED_FEATURES}}" = "chestnut hair, round glasses, off-white shirt, dark green shorts, tiny chestnut on the head"
  "{{STYLE_ONE_LINE}}" = "clean white-background hand-drawn Chinese article illustrations with restrained humor and clear personal-brand recognition"
  "{{BACKGROUND_RULE}}" = "Use a clean white background. Avoid complex scenery, gradients, shadows, or paper textures."
  "{{LINE_RULE}}" = "Use mainly black hand-drawn linework with slight human wobble. Do not make the lines mechanical or heavy."
  "{{PRIMARY_COLOR_USE}}" = "Use black for primary linework, character details, and main props."
  "{{ACCENT_COLOR_USE}}" = "Use red only for emphasis, problems, warnings, or key results."
  "{{SECONDARY_COLOR_USE}}" = "Use orange for the main path, and blue for system feedback or secondary explanation."
  "{{AESTHETIC_DIRECTION}}" = "The result should feel like an explanatory illustration inside an article, not a cute poster, course page, or formal flowchart."
  "{{AGE_FEEL}}" = "young but not childish"
  "{{HAIR_OR_HEAD}}" = "chestnut hair with a tiny chestnut on top"
  "{{FACE_FEATURES}}" = "round glasses, clear eyes, and a lightly focused expression"
  "{{CLOTHING}}" = "off-white shirt and dark green shorts"
  "{{SIGNATURE_OBJECT}}" = "tiny chestnut on the head"
  "{{BODY_RATIO}}" = "about 2.5 heads tall"
  "{{FIXED_COLORS}}" = "chestnut brown, off-white, and dark green"
  "{{PERSONALITY}}" = "focused, slightly awkward, willing to organize messy problems by hand"
  "{{READER_RELATION}}" = "like a small helper who reads with the audience and breaks down a problem together"
  "{{VISUAL_ROLE}}" = "moving, decomposing, filtering, repairing, labeling, and checking complex information"
  "{{ACTION_1}}" = "moving paper boxes"
  "{{ACTION_2}}" = "filtering cards"
  "{{ACTION_3}}" = "repairing a broken workflow"
  "{{ACTION_4}}" = "placing labels on key points"
  "{{ACTION_5}}" = "checking output results"
}

function Expand-Template {
  param(
    [string] $TemplatePath,
    [string] $DestinationPath
  )

  $content = Get-Content -LiteralPath $TemplatePath -Raw -Encoding UTF8
  foreach ($key in $values.Keys) {
    $content = $content.Replace($key, $values[$key])
  }
  Set-Content -LiteralPath $DestinationPath -Value $content -Encoding UTF8
}

Expand-Template -TemplatePath (Join-Path $packageRoot "templates\personal-ip-skill-template.md") -DestinationPath (Join-Path $outputDir "SKILL.md")
Expand-Template -TemplatePath (Join-Path $packageRoot "templates\references\style-dna-template.md") -DestinationPath (Join-Path $outputDir "references\style-dna.md")
Expand-Template -TemplatePath (Join-Path $packageRoot "templates\references\ip-profile-template.md") -DestinationPath (Join-Path $outputDir "references\ip-profile.md")
Expand-Template -TemplatePath (Join-Path $packageRoot "templates\references\composition-patterns-template.md") -DestinationPath (Join-Path $outputDir "references\composition-patterns.md")
Expand-Template -TemplatePath (Join-Path $packageRoot "templates\references\prompt-template-template.md") -DestinationPath (Join-Path $outputDir "references\prompt-template.md")
Expand-Template -TemplatePath (Join-Path $packageRoot "templates\references\qa-checklist-template.md") -DestinationPath (Join-Path $outputDir "references\qa-checklist.md")

$agent = @"
version: 1
agent:
  name: $SkillName
  short_description: "Generate Chinese article illustrations in the Lizi Student personal IP style."
  default_prompt: "Use $skillInvoke to design and generate several article illustrations for this Chinese article."
"@
Set-Content -LiteralPath (Join-Path $outputDir "agents\openai.yaml") -Value $agent -Encoding UTF8

$assetReadme = @"
# Asset Slot

This public sample does not include private images.

Put approved reference images for this slot here before real use. Do not publish personal photos, private character sheets, or unauthorized source assets.
"@

foreach ($dir in $assetDirs) {
  Set-Content -LiteralPath (Join-Path $outputDir "$dir\README.md") -Value $assetReadme -Encoding UTF8
}

Write-Output $outputDir
