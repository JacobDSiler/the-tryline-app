The Tryline - website fix (blank customer screen + git mix-up)
================================================================

What this is
-------------
Just 6 files: index.html, till.html, kitchen.html, specials.html,
menu.html, sw.js. These replace the ones with the same names already
in your project folder. Nothing else needs to change.

What's fixed
-------------
1. The blank gray customer screen - a bug in my own code (a "hide the
   page until I say so" trick) could leave the page permanently blank
   if anything else went wrong on the page. Removed that trick - worst
   case now is a tiny flash before a staff device redirects, never a
   stuck blank screen.
2. New: a speaker icon (top-right of every staff screen) that mutes or
   unmutes a chime that plays whenever a new order comes in on the
   Till or Kitchen screen. It's a synthesized beep, not an audio file,
   so there's nothing extra to install - it just works once these
   files are live. The on/off choice is remembered per device and
   shared across all the staff screens.
3. Also carries the "View Customer App Screen" nav fix and sold-out
   item handling from before, in case the old corrupted copy never
   picked those up properly either.

How to install this - the simple way (recommended, since the last two
attempts at fixing this with git didn't fully go through)
------------------------------------------------------------------------
Your project folder on your PC has gotten tangled up in an unfinished
git merge, which is why the LIVE website still shows a bit of broken
text in the menu and the blank screen. Rather than untangle that
mess, the cleanest fix is to start that one folder fresh:

1. If the watcher is running, stop it first: double-click
   stop-watcher.cmd in your project folder (skip this if you don't
   have that file or aren't sure - it's not critical).

2. Rename your current project folder, don't delete it. For example
   if it's called "the-tryline-app", rename it to
   "the-tryline-app-OLD". This is just a safety backup - you can
   delete it later once everything is confirmed working.

3. Open Command Prompt (or PowerShell) in the folder that USED TO
   contain that project (i.e. where "the-tryline-app-OLD" now sits),
   and run:

     git clone https://github.com/JacobDSiler/the-tryline-app.git

   This downloads a completely fresh copy into a new
   "the-tryline-app" folder, matching GitHub exactly - no leftover
   merge mess.

4. Copy the 6 files from THIS zip into that fresh "the-tryline-app"
   folder, overwriting the files with the same names when Windows
   asks.

5. In that same Command Prompt window, make sure you're inside the
   fresh "the-tryline-app" folder (type: cd the-tryline-app if you're
   not already there), then run these three commands one at a time:

     git add -A
     git commit -m "Fix blank customer screen and add order sound"
     git push

   This should go through cleanly with no merge prompts - a fresh
   clone starts in sync with GitHub, so this is just a normal,
   ordinary commit on top.

6. Give Netlify a minute or two to rebuild, then reload the site and
   check: the customer screen should show the menu (not blank), the
   staff screens should have no "<<<<<<< HEAD" tab, and tapping the
   speaker icon on the Till screen should mute/unmute the chime.

7. If you use the watcher day to day, you can restart it now with
   start-watcher.cmd.

If step 5's "git push" asks for a username/password and you're not
sure what to put in, stop and send me what it says rather than
guessing - that usually means it wants a login you haven't set up
on this fresh clone yet, which is easy to sort out but worth
checking rather than fighting through blind.
