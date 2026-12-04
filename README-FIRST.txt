The Tryline - website update #5 (add-ons after the item's already in the cart)
=========================================================================

What's new in this zip
-------------------------
1. FIX: on the Staff Till, you can now add or change a drink's add-ons
   AFTER it's already in the order, not just before. Every cart line
   for an item that has add-ons (syrup, toppings, etc.) now shows its
   own small "+ Add-ons" button - tap it any time to open the same
   picker as before, pre-filled with whatever's already chosen. This
   matches how a real order actually goes ("a latte... oh, can you
   add caramel syrup and whipped cream? actually make it hazelnut")
   instead of forcing add-ons to be picked as the very first tap.

   If someone's ordered more than one of the same drink, this edits
   one cup at a time - tap it again for the next one if several need
   the same change.

2. Service worker cache bumped again so staff devices pick this up
   on next load instead of serving the old cached version.

Everything from update #4 is still included: fast single-tap add on
the till (no forced prompt), the toppings add-on group on hot
chocolates, ticket/receipt headers + QR code, loyalty points,
sound toggle, icon fix, preview "Back to Till" button, and the
absolute-path/blank-screen fixes.

Not included here: the menu.html build-script fix (scripts/sync-www.js)
- you already made that edit straight on GitHub, so it's live on
origin and doesn't need to come through a zip.

How to install (same method as before)
------------------------------------------
1. Stop the watcher if running: stop-watcher.cmd
2. Rename your current project folder as a backup.
3. git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy these 6 files into the fresh clone, overwriting when asked.
5. git add -A
   git commit -m "Till: let staff add/change add-ons on a cart line after the item's added"
   git push
6. Check Netlify's Deploys tab to confirm the build picks it up.
7. Restart the watcher with start-watcher.cmd if you use it.
