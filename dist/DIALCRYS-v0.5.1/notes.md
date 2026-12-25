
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

