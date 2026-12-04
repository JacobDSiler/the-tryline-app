The Tryline - website update #2 (favicon/flicker fix + new features)
=========================================================================

IMPORTANT FIRST: your GitHub push from earlier today DID work. I checked
the repository directly - index.html and till.html are both clean on
GitHub, no leftover merge-conflict text. The problem is on NETLIFY's
side: the live site is still serving an old, stale build from before
your fix, and hasn't picked up your newer commits. That's not something
I can fix from here - please open your Netlify dashboard
(app.netlify.com), find this site, and check the "Deploys" tab:
  - Is there a deploy attempt around today's commits that FAILED (shown
    with a red/orange status)? If so, open it and send me a screenshot
    or the error text from the build log.
  - Or does it look like no new deploy even triggered? If so, the
    GitHub-to-Netlify connection may have come unlinked - check
    Site settings > Build & deploy > Continuous deployment.
Once that's sorted and a deploy succeeds, everything below will show up
on the live site automatically on the next push.

What this explains
---------------------
- "Edit Menu" 404ing, the still-broken nav tab, and the odd
  /order/till.html flicker you saw are ALL just the site being stuck on
  that old stale build - not new bugs. They should disappear once
  Netlify actually deploys your latest commit.

What this zip is
-------------------
Just 6 files: index.html, till.html, kitchen.html, specials.html,
menu.html, sw.js. These replace the ones with the same names in your
project folder - same simple "fresh clone + overwrite + push" method as
last time (see below). They include:

1. FIX: a real bug I found and fixed - several links (the favicon, the
   manifest, the staff-till redirect) used relative paths like
   "icons/icon-192.png" instead of "/icons/icon-192.png". Normally
   harmless, but the customer app's address bar sometimes shows a
   virtual path like "/order/menu" (for the cart/payment screens) - and
   from THERE, a relative link resolves wrong and 404s, or redirects to
   the wrong page entirely. This is very likely what caused the
   flickering and the missing favicon in your regular browser tab. Now
   every such link is absolute ("/icons/...", "/till.html", etc.) so it
   always resolves correctly no matter what virtual path the customer
   app happens to be showing.

2. FIX: the blank gray customer screen (from before) - a bug in my own
   code could leave the page permanently blank if anything else went
   wrong. Removed that trick entirely.

3. NEW: a speaker icon (top-right of every staff screen) to mute/unmute
   a chime that plays when a new order comes in on Till or Kitchen.

4. NEW: the kitchen ticket now prints "THE TRYLINE / KITCHEN" and the
   receipt prints "THE TRYLINE / Receipt" - easy to tell apart.

5. NEW: every printed receipt has a QR code at the bottom that opens
   the ordering app on the customer's own phone.

6. NEW: an optional loyalty points system, OFF by default - turn it on
   from the new "Loyalty points" panel on the Edit Menu screen. No
   accounts needed: each phone gets its own private point balance from
   its first order through the QR code. (See my message in chat about
   the "customer accounts + email" version Luke/Röisin mentioned - that's
   a bigger follow-up feature, not in this zip yet.)

How to install (same method as last time)
--------------------------------------------
1. Stop the watcher first if it's running: double-click stop-watcher.cmd
   in your project folder.
2. Rename your current project folder as a backup (e.g.
   "the-tryline-app" -> "the-tryline-app-OLD2").
3. In the folder that used to contain it, run:
     git clone https://github.com/JacobDSiler/the-tryline-app.git
4. Copy the 6 files from this zip into that fresh folder, overwriting
   when asked.
5. In that folder, run:
     git add -A
     git commit -m "Fix relative paths (favicon/flicker); add order sound, receipt QR, loyalty points"
     git push
6. THEN go check Netlify's Deploys tab as described above - that's the
   step that's actually been stuck.
7. Restart the watcher with start-watcher.cmd if you use it day to day.
