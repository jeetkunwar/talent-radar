# Talent Radar — weekly launcher (update-proof)
# Resolves the newest installed claude.exe, then runs the weekly routine headless.

$ErrorActionPreference = 'Stop'
$radar = "$env:USERPROFILE\Talent Radar"   # set to wherever this repo lives
$logDir = Join-Path $radar "logs"
if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir | Out-Null }
$stamp = Get-Date -Format "yyyy-MM-dd_HHmm"
$log = Join-Path $logDir "run-$stamp.log"

# Find newest claude.exe across versioned install folders
$ccRoot = "$env:APPDATA\Claude\claude-code"
$newest = Get-ChildItem $ccRoot -Directory |
    Sort-Object { try { [version]$_.Name } catch { [version]"0.0.0" } } |
    Select-Object -Last 1
$exe = Join-Path $newest.FullName "claude.exe"
if (-not (Test-Path $exe)) { "ERROR: claude.exe not found under $ccRoot" | Out-File $log; exit 1 }

$prompt = @'
Execute the weekly Talent Radar routine. Read routine-prompt.md in this directory and
follow it exactly: read companies.json (your memory), scan free sources for new Indian
fintech and enterprise/AI rounds (<= Series B) from the last ~10 days, score against
rubric.md, detect inflection vs prior scores, update companies.json, and write a new
digest into digests/ using digest-template.md. Inflection movers only. Never fabricate
facts; cite every score >= 6 with a URL. Use today's actual date.
'@

Set-Location $radar
"=== Talent Radar run $stamp using $exe ===" | Out-File $log
& $exe -p $prompt `
    --add-dir $radar `
    --permission-mode bypassPermissions `
    --model opus 2>&1 | Tee-Object -FilePath $log -Append
"=== exit code $LASTEXITCODE ===" | Out-File $log -Append
