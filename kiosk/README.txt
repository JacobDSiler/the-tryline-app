The Tryline - kiosk printing launchers
=======================================

What's in this folder
----------------------
start-till.cmd             - opens the Staff Till screen, silent printing
start-kitchen.cmd          - opens the Kitchen Screen, silent printing
Launch Till (no window).vbs    - same as start-till.cmd but no black
                                  console window flashes up
Launch Kitchen (no window).vbs - same as start-kitchen.cmd, no flash

Pick whichever pair you need for the EPOS screen (almost certainly
just the Till one, since that's the single screen doing both order
entry and receiving remote orders).

Why the print dialog was popping up
------------------------------------
Chrome's --kiosk-printing flag only takes effect when Chrome starts
a brand new, separate process. If Chrome is already open anywhere on
the PC (even just a normal browsing window), double-clicking a
shortcut with --kiosk-printing in it actually just asks that
*already running* Chrome to open another window - and the flag gets
silently ignored, so you still get the normal "Print" dialog.

These two .cmd files fix that by giving the till/kitchen window its
own separate browser profile (a folder under
%LOCALAPPDATA%\TrylineKiosk\), so Chrome always starts a genuinely
new, independent process no matter what else is open. That's what
makes tickets print straight to the default printer with no dialog.

One side effect, in a good way: because it's a fresh profile, Chrome
re-fetches the site's branded icon instead of reusing whatever was
cached in your everyday Chrome profile - so this should also clear
up the generic-looking icon you saw in the window title bar.

First time you run it
-----------------------
1. Plug in and switch on the receipt printer, and make sure it's set
   as the Windows default printer (Settings > Bluetooth & devices >
   Printers & scanners > pick it > "Set as default").
2. Double-click start-till.cmd (or the "no window" .vbs version).
3. A till window should open with no address bar - that's expected,
   it's running as an app window, not a normal browser tab.
4. Place a test order from a phone and confirm the kitchen ticket
   prints automatically with no dialog in the way.

Putting a proper-looking shortcut on the desktop or taskbar
-----------------------------------------------------------
Double-click "Create Desktop Shortcut.vbs" once. It drops a single
shortcut called "The Tryline Till" on the Desktop that already has
the real Tryline icon on it (no cryptic gears icon, no manual
"Change Icon" fiddling). From there you can drag it onto the
taskbar or pin it to Start.

If you'd rather not have the whole kiosk folder sitting on the
Desktop or in Downloads, move this entire project folder somewhere
out of the way first (e.g. a folder under Documents), then run
"Create Desktop Shortcut.vbs" from its new location - the shortcut
it creates will still find everything correctly.

Making the EPOS boot straight into it
----------------------------------------
Press Win+R, type shell:startup, hit Enter - that opens your
Startup folder. Drop a copy of the desktop shortcut above into it,
and the till screen will open automatically every time that PC
starts up or signs in. Handy for a dedicated EPOS machine that
nobody needs to log into Windows and go find a browser on.

Troubleshooting
-----------------
- Still see a print dialog? Make sure no other window from the SAME
  shortcut is already open - close it fully (not just minimised)
  and relaunch.
- Wrong printer printing? Change the Windows default printer; the
  flag always prints silently to whatever that is.
- Want to point this at a different web address later (e.g. once
  you have a custom domain)? Open start-till.cmd / start-kitchen.cmd
  in Notepad and edit the URL= line near the top.
