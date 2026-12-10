The Tryline - combined fix: receipt over-printing, food screen scroll, Edit Menu text
=========================================================================

Everything from today's two fixes in one package, so it's a single
install instead of two.

1. Receipt over-printing. till.html and kitchen.html's print styles
   never told the browser how long a "page" is, so the printer driver
   fell back to its own default page length (often a full A4/Letter
   sheet) before cutting. On a continuous thermal roll that meant
   feeding way past the actual receipt content - the metre of blank
   roll from a two-line hot chocolate order. Fixed with an explicit
   @page size (72mm wide, height set to hug the content) in both
   files, so the roll cuts right after the receipt ends.

2. Food screen scroll bug. On the till's "new order" screen, a nested
   flexbox scroll bug meant the scrollable food grid never properly
   shrank to fit the screen, so the last item in a long category
   (Quick Oats Strawberry, last in Food) could end up stuck below
   where scrolling could reach it. Fixed in till.html.

3. Edit Menu subtitle. Removed "nothing to ask Jacob for" from the
   text at the top of the Edit Menu screen - it now just says changes
   save instantly and show up live within a few seconds.

Also bumped the service worker cache version so staff devices and the
till pick all of this up right away instead of serving old cached
files.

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
   git commit -m "Fix receipt over-printing, food-screen scroll bug, and Edit Menu subtitle text"
   git push
4. Worth doing one test print on the ePOS afterward to confirm the
   receipt cuts cleanly right after the content.
