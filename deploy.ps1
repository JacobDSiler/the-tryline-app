# =============================================================================
# The Tryline - deploy on every change.
#
# The central watcher (google-play-console-management\watcher.ps1) runs this
# any time a file changes anywhere under this project (fileChange mode). It:
#
#   1) Refreshes www/ from the root web source (index.html, kitchen.html,
#      specials.html, themes.js, markup-overlay.js) - same files Netlify
#      serves and what Capacitor packages into the native apps.
#   2) Publishes www/ straight to the live Netlify demo site, so Sam & the
#      client always see the latest version at tryline-coffee-and-food.netlify.app.
#   3) Commits + pushes to GitHub. That push is what makes the GitHub Actions
#      pipeline (.github/workflows/release.yml) build the iOS + Android apps
#      and upload them to TestFlight / the Play Console internal track - so
#      "save a change here" is the entire release process end to end.
#
# Nothing here touches production listings - TestFlight and the Play internal
# track are both private, review-before-promote tracks. Promoting a build to
# real customers is still a manual step in each console.
# =============================================================================
$ErrorActionPreference = "Continue"
$here = $PSScriptRoot
Set-Location $here
$log = Join-Path $here "logs\deploy.log"
New-Item -ItemType Directory -Force -Path (Join-Path $here "logs") | Out-Null
function Log($m){ $line = "{0}  {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $m; Write-Host $line; Add-Content $log $line }

Log "=== deploy start ==="

# 1) Sync web source -> www/
Log "Syncing web assets into www/..."
cmd /c "npm run sync:web" 2>&1 | ForEach-Object { Log $_ }

# 2) Publish www/ to Netlify, if we have real credentials for this project
$netCfg = $null
foreach ($p in @((Join-Path $here "web-netlify.json"), "C:\dev\google-play-console-management\web-netlify.json")) {
  if (Test-Path $p) { try { $netCfg = Get-Content $p -Raw | ConvertFrom-Json; } catch {}; if ($netCfg -and $netCfg.siteId -eq "92d162d9-fc8e-4e1e-8014-9bc813dd5d73") { break } }
}
$haveCreds = $netCfg -and $netCfg.authToken -and $netCfg.siteId -and ($netCfg.authToken -notmatch 'PASTE') -and ($netCfg.siteId -notmatch 'PASTE')
if ($haveCreds) {
  Log "Deploying www/ to Netlify site $($netCfg.siteId)..."
  cmd /c "npx --yes netlify-cli deploy --prod --dir www --auth $($netCfg.authToken) --site $($netCfg.siteId)" 2>&1 | ForEach-Object { Log $_ }
  if ($LASTEXITCODE -eq 0) { Log "Netlify deploy OK." } else { Log "Netlify deploy FAILED - check web-netlify.json." }
} else {
  Log "No web-netlify.json credentials found - skipping Netlify deploy."
}

# 3) Commit any pending changes, then push whenever local is ahead of origin
#    (covers both "edited here" and "already committed elsewhere - e.g. by
#    the linked chat - just never pushed") -> triggers the GitHub Actions
#    store pipeline. Pushing is keyed off being ahead of origin, NOT off
#    having something new to commit, so a commit made any other way still
#    goes out on the very next tick.
Log "Checking for changes to commit..."
cmd /c "git add -A" 2>&1 | ForEach-Object { Log $_ }
$status = cmd /c "git status --porcelain"
if ($status) {
  $msg = "auto: sync " + (Get-Date -Format "yyyy-MM-dd HH:mm")
  cmd /c "git commit -m `"$msg`"" 2>&1 | ForEach-Object { Log $_ }
} else {
  Log "Nothing new to commit."
}

cmd /c "git fetch origin main" 2>&1 | ForEach-Object { Log $_ }

# If origin has commits we don't - e.g. an edit made straight on GitHub.com,
# or by the linked chat pushing via the GitHub API - rebase our own commits
# on top before pushing, instead of just trying to push and failing every
# tick from here on. Rebase (not merge) keeps history a straight line and
# never creates a merge commit on its own.
#
# If that rebase can't go cleanly (a real conflict - both sides changed the
# same lines), abort it immediately so the working tree is left exactly as
# it was, and skip the push this round rather than ever auto-resolving a
# conflict unattended. That mirrors why earlier conflict-marker corruption
# on this project happened in the first place - never let an automated
# merge write something nobody reviewed.
$behind = (cmd /c "git rev-list --count HEAD..origin/main") -as [int]
if ($behind -gt 0) {
  Log "Local is $behind commit(s) behind origin/main - rebasing before push..."
  cmd /c "git rebase origin/main" 2>&1 | ForEach-Object { Log $_ }
  if ($LASTEXITCODE -ne 0) {
    cmd /c "git rebase --abort" 2>&1 | ForEach-Object { Log $_ }
    Log "Rebase hit a conflict - aborted, working tree left as it was. Skipping push this round. Open the project folder and run 'git pull' to resolve it by hand; the watcher will push again once that's done."
    exit 1
  }
  Log "Rebase OK - local commits now sit on top of origin/main."
}

$ahead = (cmd /c "git rev-list --count origin/main..HEAD") -as [int]
if ($ahead -gt 0) {
  Log "Local is $ahead commit(s) ahead of origin/main - pushing..."
  cmd /c "git push origin main" 2>&1 | ForEach-Object { Log $_ }
  if ($LASTEXITCODE -eq 0) { Log "Pushed. GitHub Actions will build + upload to TestFlight / Play internal track." }
  else { Log "git push FAILED - check 'git remote -v' and that origin/main is set up (see SETUP.md step 1)." }
} else {
  Log "Nothing to push - up to date with origin/main."
}

Log "=== deploy done ==="
