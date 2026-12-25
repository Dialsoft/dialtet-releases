# DIALCRYS release notes

> Crystal Cascade: a real-time falling-crystal puzzle game in ANSI and RIP for The Major BBS v10
>
> By Marc (Dialsoft) and Claude (Anthropic AI).

Newest first. Each `## vX.Y` section becomes a GitHub release (zip + Setup.exe)
and is shipped inside the package as DIALCRYS\DIALCRYS.RLN.
DIALCRYS was called DIALTET up to v0.4.1.

## v0.6.1 (2026-12-25) Music and sound

> Six original tunes and 15 sound effects

New
- **Music**: a title tune, one for each stage of a game (it gets faster at
  level 6 and at level 12, or when the well is nearly full), and one each
  for winning and losing. A drum joins in when it gets tight.
- **Sound effects** for moves, turns, landings, the hold box, the countdown
  and new levels. The more rows you clear at once, the bigger the sound. In
  stereo they come from where the crystal is.
- DialComm and SyncTERM play everything; they are asked when a caller enters.
  In other programs, N on the menu turns on ANSI music. RIP callers get no
  sound, as RIP programs don't know these commands.
- **N** switches between music and effects, effects only, and off, on the
  menu and during a game. Each caller's choice is kept for next time, in
  DIALCRYS\DIALCRYS.SND.
- New settings on page 2: Music and sound, New callers hear, Music volume,
  Effects volume.

Changed
- DIALCRYS.MSG has a new layout. Setup merges your edits into it, as always.

## v0.5.1 (2026-12-25) Now called DIALCRYS

> Crystal Cascade gets its own name, proper RIP support and balanced screens

New name
- **DIALTET is now DIALCRYS.** The game is still called Crystal Cascade.
  The files are DIALCRYS.DLL, .MDF and .MSG, and the data folder is
  C:\BBSV10\DIALCRYS.
- **Nothing is lost.** Setup copies the DIALTET hall of fame, player stats and
  settings to their new names, and moves the old DIALTET files into
  DIALCRYS\BACKUP\DIALTET so the game doesn't load twice. If you install
  from the zip, the game makes the same copy on its first start. Existing
  files are never overwritten.
- **One step for you:** in the Menu Tree, point your Crystal Cascade page to
  the module "DIALCRYS Crystal Cascade". The BBS finds modules by name.

RIP
- RIP callers now get the game full size: an 80 by 24 text window in the
  8x14 font fills the whole RIP screen (before, the game sat in the top half).
- Every menu item, the hall of fame tabs and the "go back" lines can be
  clicked with the mouse.
- Checked by drawing every screen in DialComm's RIP engine and clicking each
  item.

Balanced screens
- Every screen is laid out as a mirror image: the play screen has the well in
  the middle with matching boxes on both sides (hold, stats and goal on the
  left; next, coming up and bonus on the right), and the menu, hall of fame,
  help and messages are centered both ways. The tests check this for every
  well size, frame style and theme.
- The play screen's goal box shows how far it is to the next level (or the
  Sprint goal, or the time left) with a progress bar.

Built the way the v10 guide asks (chapter 32)
- Keys are only stored as they arrive; the game handles them right after,
  in the BBS's own status routine. Nothing waits and nothing blocks.
- While you play, pages and messages are held off (HOLDMSG), global
  commands and screen pauses are off. All of it comes back when you leave,
  open a setup screen or hang up.
- Every text players see is now an option in DIALCRYS.MSG (CNF page
  "Screen texts", about 110 of them), so you can reword or translate the
  game. A text that is too long, or that changes a %d or %s, is not used:
  the built-in text is shown and the audit trail says DIALCRYS TEXT NOT
  USED. The setup screen titles are in DIALCRYS.MSG too.
- No screen update can be broken by the BBS's line wrapping: output after
  each cursor move is kept short (GSBL guide, btutsw).
- The code has full comments again, with the guide sections it follows.

Note: DIALCRYS.MSG has a new layout (MSGVER 2). Install all three files of
this release together.

## v0.4.1 (2026-12-24) New installer

> A new installer and uninstaller, with the Dialsoft logo animation

- Every build now has a revision number of its own, such as 0.4.1. The last
  number goes up with each build, and the file name, the setup and uninstall
  windows, Windows Settings, the program and these notes all show it.
- **New installer.** It checks your folder as you type, finds the version you have, and says what to do next when it is done. Your settings and data are kept, as before.
- **It notices a running BBS**, waits until you have shut it down, and never replaces files under it. That also holds for a silent installation (`/S`).
- **New uninstaller.** It lists what goes and what stays. Your data is only deleted when you tick the box and confirm it.
- **Listed in Windows Settings > Apps**, so you can remove it there too. For this, Setup now writes one registry entry.
- `DIALINST.LOG` in the DIALTET folder records what Setup did.
- The module itself has not changed.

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
