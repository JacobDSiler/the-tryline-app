// Copies the deployed web source (root of this repo — same files pushed to
// Netlify) into www/, the folder Capacitor packages into the native app.
// Run via `npm run sync:web` (or `npm run cap:sync`, which also runs
// `npx cap sync` after). Keeps a single source of truth: edit index.html /
// kitchen.html / specials.html / themes.js / markup-overlay.js at the repo
// root, never inside www/ directly.
const fs = require("fs");
const path = require("path");

const ROOT = path.resolve(__dirname, "..");
const WWW = path.join(ROOT, "www");
const FILES = ["index.html", "kitchen.html", "specials.html", "till.html", "install.html", "menu.html", "privacy.html", "markup-overlay.js", "themes.js", "manifest.json", "manifest-kitchen.json", "sw.js", "_headers"];

fs.mkdirSync(WWW, { recursive: true });
for (const f of FILES) {
  const src = path.join(ROOT, f);
  if (!fs.existsSync(src)) { console.warn("skip (not found):", f); continue; }
  fs.copyFileSync(src, path.join(WWW, f));
  console.log("synced", f);
}

// icons/ is a folder, not a single file — copy it recursively so a fresh
// build environment (Netlify's own, or a brand new checkout) ends up with
// the PWA icons too; www/ is gitignored, so nothing here is checked in.
const iconsSrc = path.join(ROOT, "icons");
const iconsDest = path.join(WWW, "icons");
if (fs.existsSync(iconsSrc)) {
  fs.mkdirSync(iconsDest, { recursive: true });
  for (const f of fs.readdirSync(iconsSrc)) {
    fs.copyFileSync(path.join(iconsSrc, f), path.join(iconsDest, f));
  }
  console.log("synced icons/");
}
