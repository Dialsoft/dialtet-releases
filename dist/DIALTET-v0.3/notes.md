
> Fixes the settings screens, which could show values in the wrong boxes

Fixed
- Settings page 1: the one-digit "Upcoming shown" box was too narrow for the
  BBS to accept as a box, so every value after it landed in the wrong place and
  Exit could be out of reach. It is two wide now.
- Both settings pages overwrote information the BBS needs to lay out its boxes.
  The screen is now cleared at the right moment.
- After a caller hung up during a game, pages could stay switched off for the
  next caller on that channel until they logged on again.

New
- If a settings page and the game's list of settings ever disagree, the page
  stays closed, says so, and writes DIALTET FSD SCREEN OFF to the audit trail.
  Nothing is changed.

Changed
- Every build now checks the source against the rules of the v10 Server
  Developer's Guide and the GSBL Programmer's Guide that led to these fixes,
  and the stand-in BBS used for testing enforces them too.

