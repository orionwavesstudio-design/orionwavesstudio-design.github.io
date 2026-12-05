# Windows acceptance checks — Orion Code Market
# Read-only checks; screenshots are saved to a temporary directory.
param([string]$SiteRoot="", [string]$OutputDir="", [switch]$SkipBrowser)
$ErrorActionPreference="Stop"
if (-not $SiteRoot) { $SiteRoot=(Resolve-Path (Join-Path $PSScriptRoot "..")).Path }
if (-not $OutputDir) { $OutputDir=Join-Path $env:TEMP "OCM-Site-QA" }
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
$fail=[System.Collections.Generic.List[string]]::new()
$pass=0
function Check([bool]$condition,[string]$description) {
  if ($condition) { $script:pass++; Write-Host "[PASS] $description" }
  else { $script:fail.Add($description); Write-Host "[FAIL] $description" }
}
$pages=@("index.html","logiciels.html","business-suite.html","processus.html","contact.html","informations-legales.html","en/index.html","en/software.html","en/business-suite.html","en/approach.html","en/contact.html","en/legal.html")
$assets=@("assets/site.css","assets/site.js")
$images=@("assets/captures-business-suite/overview.webp","assets/captures-business-suite/visits.webp","assets/captures-business-suite/quotations.webp","assets/captures-business-suite/quality.webp","assets/captures-business-suite/inventory.webp")
Check (Test-Path $SiteRoot -PathType Container) "Site folder"
foreach ($path in ($pages+$assets+$images)) { Check (Test-Path (Join-Path $SiteRoot $path) -PathType Leaf) "File: $path" }
foreach ($page in $pages) {
  $full=Join-Path $SiteRoot $page
  if (!(Test-Path $full -PathType Leaf)) { continue }
  $html=Get-Content -Raw -Encoding UTF8 $full
  Check (($html -match 'name=["'']robots["'']') -and ($html -match 'noindex')) "Draft noindex: $page"
  Check ($html -match 'name=["'']viewport["'']') "Viewport: $page"
  foreach ($item in [regex]::Matches($html,'(?:href|src)=["'']([^"'']+)["'']')) {
    $url=$item.Groups[1].Value
    if ($url -match '^(?:https?:|mailto:|tel:|data:|#|javascript:)') { continue }
    $relative=($url -split '[?#]')[0]
    if (!$relative -or $relative.StartsWith("/")) { continue }
    $target=Join-Path (Split-Path $full -Parent) ($relative.Replace("/",[IO.Path]::DirectorySeparatorChar))
    Check (Test-Path $target -PathType Leaf) "Reference $page to $relative"
  }
}
$js=Join-Path $SiteRoot "assets/site.js"
if (Test-Path $js) {
  if (Get-Command node -ErrorAction SilentlyContinue) {
    & node --check $js
    Check ($LASTEXITCODE -eq 0) "JavaScript syntax"
  } else { Write-Host "[NOT RUN] Node.js unavailable" }
}
if (!$SkipBrowser) {
  $edge=@("C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe","C:\Program Files\Microsoft\Edge\Application\msedge.exe") | Where-Object {Test-Path $_} | Select-Object -First 1
  if ($edge) {
    foreach ($dims in @(@(1440,900),@(390,844))) {
      foreach ($page in @("index.html","en/index.html","business-suite.html","en/business-suite.html")) {
        $w=$dims[0];$h=$dims[1]
        $tag=$page.Replace("/", "_").Replace(".html","")+"_"+$w
        $output=Join-Path $OutputDir ($tag+".png")
        $profile=Join-Path $OutputDir ("profile_"+$tag)
        $uri=([System.Uri](Join-Path $SiteRoot $page)).AbsoluteUri
        & $edge --headless --disable-gpu --no-first-run "--user-data-dir=$profile" "--window-size=$w,$h" "--screenshot=$output" $uri 2>$null | Out-Null
        Check (Test-Path $output -PathType Leaf) "Edge screenshot: $tag"
      }
    }
  } else { Write-Host "[NOT RUN] Microsoft Edge unavailable" }
}
$report=@{checkedAt=(Get-Date).ToString("o");siteRoot=$SiteRoot;passed=$pass;failed=$fail.Count;failures=@($fail)}
$report | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 (Join-Path $OutputDir "report.json")
Write-Host ("Summary: "+$pass+" passed, "+$fail.Count+" failed.")
if ($fail.Count -gt 0) { exit 1 }
