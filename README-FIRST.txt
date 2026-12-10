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
