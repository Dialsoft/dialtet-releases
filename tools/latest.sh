#!/bin/sh
# ---------------------------------------------------------------------------
# tools/latest.sh - writes latest.json for DIALCRYS (called DIALTET up to v0.4.1).
#
# dialsoft.com reads this file to show the newest version on the DIALTET page
# and to send its download buttons to the newest file. Run by publish.yml
# after the GitHub releases exist, so every link in the file already works.
#
# The newest version is the highest dist/DIALTET-v<X.Y> folder (version sort,
# so v0.16 beats v0.9). The date comes from that version's heading in
# RELEASE_NOTES.md ("## v0.16 (2026-12-20) ..."), the description from its
# first "> " line.
# By Marc (Dialsoft) and Claude (Anthropic AI).
# ---------------------------------------------------------------------------
set -e
REPO=Dialsoft/dialcrys-releases; MOD=DIALCRYS
cd "$(dirname "$0")/.."
# newest version of either name (DIALTET-v0.3 < DIALCRYS-v0.5.1)
TAG=$(ls -d dist/DIALTET-v* dist/"$MOD"-v* 2>/dev/null | xargs -n1 basename | sed 's/^\(.*\)-v\(.*\)$/\2 \1-v\2/' | sort -V | tail -1 | cut -d" " -f2)
VER=${TAG#*-v}
D=dist/$TAG
DATE=$(sed -n "s/^## v$VER (\([0-9-]*\)).*/\1/p" RELEASE_NOTES.md 2>/dev/null | head -1)
DESC=$(sed -n 's/^> //p' RELEASE_NOTES.md 2>/dev/null | head -1 | sed 's/\\/\\\\/g; s/"/\\"/g')
U="https://github.com/$REPO/releases/download/$TAG"
cat > latest.json <<JSON
{
  "name": "$MOD",
  "description": "$DESC",
  "version": "$VER",
  "tag": "$TAG",
  "published": "$DATE",
  "setup": "$U/$TAG-Setup.exe",
  "setup_size": $(wc -c < "$D/$TAG-Setup.exe"),
  "zip": "$U/$TAG.zip",
  "zip_size": $(wc -c < "$D/$TAG.zip"),
  "release": "https://github.com/$REPO/releases/tag/$TAG",
  "notes": "https://raw.githubusercontent.com/$REPO/main/RELEASE_NOTES.md",
  "install": "https://raw.githubusercontent.com/$REPO/main/INSTALL.TXT"
}
JSON
echo "latest.json -> v$VER"
