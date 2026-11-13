# Personal party class icons — 0.11.6

## November 4 — 0.11.6 personal group class icons

Requested checkpoint was completed BEFORE feature edits: 71d25c9, pushed to
origin/main. It contains the reviewed 0.11.5 launcher fix; Tony confirmed its
Leatrix tooltip in game. The new 0.11.6 work remains uncommitted for review.

GC now draws a small round Blizzard class icon with a class-colored border
above visible friendly nameplates for party/raid members only, excluding self,
pets, NPCs and unrelated players. Personal display only; no shared raid markers,
nameplate CVars or third-party code/settings are changed. Default ON for new and
existing profiles. Left-click cyan icon > Markers > Class icons above
party/raid members; OFF applies immediately, survives reload, Reset restores ON.

Uses public C_NamePlate/nameplate events and group predicates; forbidden plates
are skipped. Requires friendly nameplates visible (Shift+V), nameplate range and
client permission. Protected dungeon/raid plates can be unavailable; this does
not bypass those restrictions. Combat alone does not disable accessible plates.
Real group only: demo creates no overhead icons. BetterBlizzPlates class icons
should be OFF or PvP-restricted to avoid duplicate icons over teammates.

BetterBlizzPlates v2.2.2 screenshot has BOTH Arena only and BG only checked. Its
class-icon code applies both restrictions, so that combination hides icons.
Use BG only ON / Arena only OFF for battlegrounds, or the reverse for arenas
on clients supporting them. These modes still include non-party friendlies;
BetterBlizzPlates is not the documented party-only solution.

Verification: 20 Lua 5.1 suites and structure pass. New regression covers startup
plates, party/raid filter, class swap, roster leave/join, plate reuse/removal,
combat, secret/unknown data, protected/unavailable plates, saved false, reset,
checkbox help and no unnecessary map rebuild. Native WoW rendering is doubled.
GC-225 OPEN: after full client restart confirm class icon only above a real
teammate, stranger/NPC/pet exclusion, live OFF/ON, reload persistence and icon
placement alongside enabled nameplate addons, in Hardcore and stock Forever.

### Installation and manual check

Fully exit and reopen WoW because the TOC adds PartyMarkers.lua. Confirm
Group Compass 0.11.6 loaded in chat. Join a real party near another player.
Enable friendly nameplates (Shift+V). Expect a 22px round class badge and 26px
class-colored ring above each available group nameplate, without a badge on
non-group players, NPCs, pets or yourself. Leave the group: badge disappears.
Left-click cyan icon > Markers: turn Class icons above party/raid members
OFF/ON. OFF should hide immediately and stay off after /reload; Reset turns ON.
Class badges are separate from compass/map marker shapes and sizes. No spec
inference, arbitrary world projection, camera tracking or cross-world badges.
Turn off BBP Class Indicator, or restrict it to one PvP mode to prevent duplicates.

### Files and checks

Runtime: PartyMarkers.lua (new), Settings.lua (saved boolean), Options.lua (toggle
and help), Core.lua (startup), GroupCompass.toc (module/version). Tests: new
party_markers_test.lua plus settings/options/classic/core/maps composition.
Structure checker updated for the new runtime/test files. README, status, PRD,
design, actions, progress, manifest and this guide track the change.

Commands: python scripts/run_tests.py; python scripts/check_structure.py;
python scripts/build_zip.py; git diff --check. Native nameplates and masks are
mocked in regression tests; in-game size/placement/protected-area behavior remain
manual checks. No third-party addon's code is changed or required by this feature.

Checkpoint 71d25c9 was pushed before edits. New feature is not committed/pushed.

### November 4 install and final review

Installed 32 byte-for-byte source files into each exact GroupCompass directory
in Hardcore and Forever. The automatic review blocked directory clearing; used
a safer in-place copy with an exact filename-set check (no stale files, removals
or backups). No SavedVariables were written. Build ZIP integrity/source match
and git diff --check passed. Docs describe the same toggle and native limits.
Current feature is uncommitted; earlier milestone 71d25c9 is pushed.

Final compatibility review: use native GetUnit() when available (including nil after removal); otherwise read Era native UnitFrame.unit only when accessible. Both native layouts and stale legacy-field clearing have regression coverage. All 17,555 third-party files hashed unchanged during installation.

Native update November 4: Tony reports seeing the marker. The saved-toggle UI and party-only exclusion checks still await confirmation; direct him to cyan left-click > Markers, at the top of the Markers page. Do not infer Forever/instance acceptance from this observation.

## November 4 — 0.11.7 Markers options organization

Renamed Map markers tab to Markers. Party member markers now has its own heading,
class-icon toggle and short group-only explanation at the TOP. A visible divider
separates the map-marker icon, size, effect, color and preview controls below.
Options panel is 100 UI pixels taller so all controls/footer remain separated.
Settings defaults and behavior are unchanged; no migration or provider edits.

Files for this follow-up: Options.lua, GroupCompass.toc (0.11.7), existing
options_test.lua and classic_test.lua, README, this guide/status/memory updates.
The earlier 0.11.6 feature remains uncommitted alongside this follow-up.
20 Lua 5.1 suites pass, including top-before-map ordering and unchanged toggle
persistence/help/reset, structure and ZIP integrity/source checks pass.
Native appearance still needs Tony's check: /reload, cyan left-click > Markers;
class-icon checkbox should be the first setting, map controls below the divider.
No new dependency, duplicated toggle or obsolete runtime file introduced.
