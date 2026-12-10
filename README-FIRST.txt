<<<<<<< HEAD
The Tryline - print fix v2 (fixed page height instead of auto)
=========================================================================

Everything so far, in one package again (till.html, kitchen.html,
menu.html, sw.js).

What changed from last time: the first fix set the print page height to
"auto" (exactly as tall as the content). That's the normal fix, but
the EPOS's built-in printer driver doesn't seem to honour "auto" - it
kept feeding blank paper after the real content finished, only
stopping once it hit its own default page length (which is what was
producing the long feed even after this was supposedly fixed).

Switched to a fixed page height of 200mm instead of auto, in both
till.html and kitchen.html. 200mm is generous enough for any real
order (even a long one with several items and the QR code on a
customer receipt) but nowhere near the metre-plus it was feeding
before. Fixed-height pages are more reliably supported across
different printer drivers than "auto" ones, which is likely why this
one didn't take the first time.

Also still includes the food-screen scroll fix and the Edit Menu
subtitle text change from before, and the cache version is bumped
again so the till actually picks this up.

How to install
----------------
1. git clone https://github.com/JacobDSiler/the-tryline-app.git (or
   use your existing working copy)
2. Copy these files in, overwriting the existing ones:
   - till.html -> project root
   - kitchen.html -> project root
   - menu.html -> project root
   - sw.js -> project root
3. git add -A
   git commit -m "Use a fixed print page height instead of auto for the EPOS printer"
   git push
4. Test print again once it's deployed. If it's STILL feeding past the
   content after this, the next thing to check is the printer's own
   paper size setting in Windows (Control Panel/Settings -> Printers ->
   that printer -> Printer properties -> Advanced -> paper size/form) -
   some drivers ignore what the webpage asks for entirely and only
   print to whatever size is configured there.
=======
The Tryline - website update #7 (add-ons are now additive, not one-per-group)
=========================================================================

What's new in this zip
-------------------------
1. FIX: syrups and toppings used to be "pick one" within each group -
   choosing Caramel replaced Vanilla, picking Whipped cream replaced
   "No topping". Now every option is its own on/off choice, so a
   customer (or the order you key in for them) can have all the
   syrups AND whipped cream AND marshmallows at once if that's what
   they want - same on the till and the customer's own ordering
   screen. Matches how people actually order: "caramel and hazelnut
   syrup, whipped cream, lots of it, and cocoa powder on top" is now
   just ticking four boxes, not something the app has to be talked
   out of.

   This applies to the toppings/syrup groups as they stand today, and
   to anything you add later too - no limit on how many options from
   how many groups can be combined on one item.

2. Everything from update #6 is still included: the fixed modifier
   group order on Edit Menu, add-ons after the item's already in the
   cart, fast single-tap add on the till, ticket/receipt headers + QR
   code, loyalty points, sound toggle, icon fix, preview "Back to
   Till" button, and the absolute-path/blank-screen fixes.

3. Service worker cache bumped again so staff and customer devices
   pick this up on next load instead of serving an old cached version.

How to install (same method as before)
------------------------------------------
1. Stop the watcher if running: stop-watcher.cmd
2. Rename your current project folder as a backup.
3. git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy these 6 files into the fresh clone, overwriting when asked.
5. git add -A
   git commit -m "Add-ons are additive (multi-select) instead of one choice per group"
   git push
6. Check Netlify's Deploys tab to confirm the build picks it up.
7. Restart the watcher with start-watcher.cmd if you use it - with the
   deploy.ps1 fix from before, it'll now pull any GitHub-only commits
   in automatically before it pushes yours.
>>>>>>> 76f141a1b667482823184950e4d264d82fc51fae
