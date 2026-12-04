The Tryline - website update #4 (till no longer prompts; Add-ons)
=========================================================================

Still waiting on: please check Netlify's Deploys tab as described
earlier - none of these updates will show up live until a Netlify
build actually succeeds from your latest GitHub commit.

What's new in this zip
-------------------------
1. FIX: the Staff Till no longer stops to ask about syrup on every
   coffee. Tapping an item now adds it straight away, same as before
   you had to acknowledge a popup. A small "+ Add-ons" button sits on
   each item's tile for the times a customer actually asks for one -
   tap that instead and the same picker as before opens.

2. The customer app's old "+ Flavour" button is renamed "+ Add-ons"
   everywhere (same gentle, optional nudge as before - not forced).

3. NEW: a second add-on group beyond syrups - "toppings" (whipped
   cream, marshmallows), offered on Hot Chocolate and Kidz Hot
   Chocolate alongside syrup. The system already supported more than
   one add-on group per item, so adding a genuinely different kind of
   add-on (not just another "flavour") was mostly about naming it
   right - "Add-ons" instead of "Flavour" - plus seeding this specific
   one since you mentioned it by name. If there's an existing live
   menu, this is added automatically the next time anyone opens Edit
   Menu - nothing manual needed, and nothing you've already
   customized there gets touched.

4. Still includes everything from the last few zips: icon colour fix,
   preview "Back to Till" button, blank-screen fix, absolute-path fix,
   sound toggle, ticket/receipt headers, receipt QR code, loyalty
   points (off by default).

How to install (same method as before)
------------------------------------------
1. Stop the watcher if running: stop-watcher.cmd
2. Rename your current project folder as a backup.
3. git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy these 6 files into the fresh clone, overwriting when asked.
5. git add -A
   git commit -m "Till: no forced syrup prompt; generalize to Add-ons; add toppings group"
   git push
6. Check Netlify's Deploys tab - that's still the step that actually
   gets any of this live.
7. Restart the watcher with start-watcher.cmd if you use it.
