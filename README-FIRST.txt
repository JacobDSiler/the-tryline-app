The Tryline - website update #6 (fixed modifier group order on Edit Menu)
=========================================================================

What's new in this zip
-------------------------
1. FIX: on the Edit Menu screen, modifier groups ("Add a syrup?", "Add a
   topping?", "Pizza Toppings", etc.) and the checkboxes next to each
   item used to reshuffle order every time anything was saved. That
   wasn't random - Firestore doesn't guarantee the order of a saved
   object's keys, only arrays, so the groups could come back in a
   different order on every read. Now the order is tracked explicitly
   (a plain list, which Firestore DOES keep in order) and stays fixed
   once set - new groups you add go on the end, and removing one just
   removes it. Existing menus pick up this fix automatically the next
   time anyone opens Edit Menu; nothing needs to be re-entered.

2. FIX: on the Staff Till, you can now add or change a drink's add-ons
   after it's already in the order, not just before - each cart line
   for an item with add-ons gets its own "+ Add-ons" button, pre-filled
   with whatever's already chosen. (From update #5 - included again
   here since this zip replaces it.)

3. Service worker cache bumped again so staff devices pick this up on
   next load instead of serving an old cached version.

Everything from earlier updates is still included: fast single-tap add
on the till, the toppings add-on group on hot chocolates, ticket/receipt
headers + QR code, loyalty points, sound toggle, icon fix, preview
"Back to Till" button, and the absolute-path/blank-screen fixes.

Not included here: the menu.html build-script fix (scripts/sync-www.js)
- you already made that edit straight on GitHub, so it's live on origin
and doesn't need to come through a zip.

How to install (same method as before)
------------------------------------------
1. Stop the watcher if running: stop-watcher.cmd
2. Rename your current project folder as a backup.
3. git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy these 6 files into the fresh clone, overwriting when asked.
5. git add -A
   git commit -m "Fix modifier group order reshuffling on Edit Menu; till add-ons after the fact"
   git push
6. Check Netlify's Deploys tab to confirm the build picks it up.
7. Restart the watcher with start-watcher.cmd if you use it.
