The Tryline - stop stale deploys being served (no-cache headers)
=========================================================================

This is about the recurring "is the update actually live yet" confusion
(Netlify shows a new deploy, but the EPOS/till still looks like it's
running the old version). The site never told Netlify or the browser
how long they're allowed to cache the app's own HTML/JS files, so a
browser could keep serving a stale copy of till.html, kitchen.html, or
sw.js for a while even after a fresh deploy went out.

Added a `_headers` file (Netlify's own config format) that tells it to
serve sw.js and every page (index/till/kitchen/menu/specials/install,
plus both manifests) with Cache-Control: no-cache - meaning the browser
always checks back in with the server before using a cached copy,
rather than potentially skipping that check for a while.

Also added _headers to scripts/sync-www.js's FILES list, since only
files in that list get copied into www/ (the folder Netlify actually
publishes) - without that, the _headers file would just sit unused at
the repo root and never take effect.

How to install
----------------
1. git clone https://github.com/JacobDSiler/the-tryline-app.git (or
   use your existing working copy)
2. Copy these files in:
   - _headers -> project root (new file)
   - scripts/sync-www.js -> overwrite existing
   - sw.js -> overwrite existing
3. git add -A
   git commit -m "Add no-cache headers so deploys stop being served stale"
   git push
4. For tonight, on the EPOS: fully close and reopen the browser (not
   just refresh the tab) to force a clean reload. If it's still showing
   the old version after that, clear cached images/files for the last
   hour (Ctrl+Shift+Delete) and reload again.
