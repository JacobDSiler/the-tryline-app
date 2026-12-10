The Tryline - auto-print off, one-print-at-a-time lock, due-soon beep
=========================================================================

Three changes, all in till.html and kitchen.html (sw.js is just the
cache bump so the EPOS actually picks these up):

1. Auto-print is now OFF. This was very likely the real cause of
   tonight's over-printing: both the Till screen and the Kitchen
   screen each ran their own "auto-print the kitchen ticket on a new
   order" listener, completely independently. With both open on the
   one EPOS sharing one printer, every new order was firing two
   separate print jobs at that same printer back to back. Staff now
   print a ticket on purpose via the Print button on either screen,
   same as before auto-print existed. The chime on a new order still
   plays either way, so nothing in the queue is silent.

2. A print queue/lock, so at most one print job is ever actually in
   flight at a time. Every print request (Ticket, Receipt, or Print
   Both) now goes through a small queue instead of calling the printer
   directly - if something is already printing, the next request waits
   its turn (with a short buffer after each job) rather than landing on
   the printer on top of whatever's still running. This is a general
   safety net against the over-printing happening again, regardless of
   what ends up causing a given double-request.

3. A second, distinct chime (three quick low beeps, different from the
   two-tone "new order" chime) for an order that's been sitting in the
   queue and is now getting close to - or past - when it needs to be
   made to stay on time. It only fires once per order, so it's a
   one-time nudge rather than a repeating alarm, and it's separate from
   the "ready and waiting too long for pickup" case, which stays as is.

How to install
----------------
1. git clone https://github.com/JacobDSiler/the-tryline-app.git (or
   use your existing working copy)
2. Copy these files in, overwriting the existing ones:
   - till.html -> project root
   - kitchen.html -> project root
   - sw.js -> project root
3. git add -A
   git commit -m "Turn off auto-print, add a one-print-at-a-time lock, and a due-soon chime"
   git push
4. Worth testing with auto-print off for a bit before deciding whether
   to bring it back in some safer form (e.g. only on one screen) - for
   now, manual printing plus the queue/lock is the safest way to get
   through service without another repeat.
