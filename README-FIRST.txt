The Tryline - website update #3 (icon colours + preview back button)
=========================================================================

Still waiting on: please check Netlify's Deploys tab as described in my
last message - none of these updates (including the last two zips) will
show up on the live site until a Netlify build actually succeeds from
your latest GitHub commit.

What's new in this zip
-------------------------
1. FIX: the red star icons. The live menu data in Firestore was seeded
   a while back, before item icons/colours existed as a feature - so
   every item fell back to a plain red star instead of its proper
   brown coffee-cup or food icon. Fixed two ways: (a) menu.html now
   automatically repairs this the moment anyone opens the Edit Menu
   screen - no manual fix needed, it just corrects itself in Firestore
   the next time that screen loads on any device; (b) brand new items
   staff add later also get a sensible default icon/colour instead of
   a red star.

2. NEW: when a staff member previews the customer screen (the "View
   Customer App Screen" link), there's now a small "← Back to Till"
   button top-left so they're never stuck there with no way back.

Still includes everything from the last two zips: the blank-screen
fix, absolute-path fix (favicon/flicker), the sound toggle, printed
ticket/receipt headers, the receipt QR code, and optional loyalty
points.

How to install (same method as before)
------------------------------------------
1. Stop the watcher if running: stop-watcher.cmd
2. Rename your current project folder as a backup.
3. git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy these 6 files into the fresh clone, overwriting when asked.
5. git add -A
   git commit -m "Fix menu icons; add preview back button"
   git push
6. Check Netlify's Deploys tab - that's still the step that actually
   gets any of this live.
7. Restart the watcher with start-watcher.cmd if you use it.
