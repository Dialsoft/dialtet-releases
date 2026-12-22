# DIALTET release notes

> Crystal Cascade: a real-time falling-crystal puzzle game in ANSI for The Major BBS v10
>
> By Marc (Dialsoft) and Claude (Anthropic AI).

Newest first. Each `## vX.Y` section becomes a GitHub release (zip + Setup.exe)
and is shipped inside the package as DIALTET\DIALTET.RLN.

## v0.3 (2026-12-22) Settings screen fixes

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

## v0.2 (2026-12-21) North American English

Changed
- All game text, the settings screen, the install guide and these notes now
  use North American English spelling (for example "Color theme" instead of
  "Colour theme" on the sysop settings page).
- No gameplay changes. Settings saved from the in-game setup screens and
  the hall of fame carry over. The installer keeps a copy of your previous
  DIALTET.MSG in DIALTET\BACKUP.

## v0.1 (2026-12-21) First release

New
- Crystal Cascade, a falling-crystal puzzle game that plays live in
  ANSI: keys act the moment they are pressed (no ENTER), crystals fall
  on their own, and only the parts of the screen that change are sent.
- Three game modes: Marathon (play until the well overflows, faster
  every 10 lines), Sprint (clear 40 lines as fast as you can) and Timed
  (best score in 2 minutes). Players pick a start level.
- Landing shadow, hold box, up to three upcoming crystals, slam (hard
  drop), lock delay, combo bonus, flashing row clears and a 3-2-1-GO
  countdown.
- Three crystal sets: CLASSIC (four-cell), PLUS (four-cell plus rare
  bonus shapes, the default) and PENTA (eighteen five-cell shapes).
- Hall of fame for each mode, personal bests for every player, and an
  optional daily game limit.
- Big-letter title screen, four color themes (Jewel, Neon, Ember,
  Mono), four crystal looks and three frame styles.
- Arrow keys, WASD, IJKL and the number pad all work.
- Two sysop setup screens on the BBS (key S and P on the game menu)
  with 44 settings, saved to DIALTET\DIALTET.CFG and in effect for the
  next game; hall of fame reset (key R).
- Pages and messages from other users are held off during play, and
  the BBS's "(N)onstop?" screen pause never cuts into the game.
- RIP callers get their text window reset so the ANSI game shows
  correctly.

Safety
- Fails safe: a DIALTET.MSG from another version turns the module off
  with an audit trail note instead of reading wrong settings; every
  setting is range-checked; a damaged hall of fame file is set aside as
  DIALTET.HSC.BAD and play goes on; the hall of fame is saved through a
  temporary file so it is never half-written.
- Screen updates never exceed what the caller's output buffer has room
  for, so slow links stay playable and the BBS is never flooded.

Testing
- Every build runs the test suite first: settings and setup screen
  checks, game rules and a 3,000-game fuzz test, hall of fame file
  damage tests, key handling and scoring tests on the real module code,
  and 735 screens replayed on an independent terminal emulator.
- Not yet run on a live board.
