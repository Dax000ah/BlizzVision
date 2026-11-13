# Markers options — 0.11.7 closeout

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

Changed files in this follow-up (existing 0.11.6 changes preserved):
- GroupCompass/Options.lua
- GroupCompass/GroupCompass.toc
- tests/options_test.lua
- tests/classic_test.lua
- README.md
- docs/PROJECT_STATUS.md
- docs/project-memory/00_START_HERE.md
- docs/project-memory/02_DESIGN.md
- docs/project-memory/03_ACTIONS_AND_TODOS.md
- docs/project-memory/04_PROGRESS_AND_DECISIONS.md
- docs/project-memory/drive-manifest.json
- docs/PARTY_CLASS_ICONS_0.11.6.md
- this closeout

Checks: python scripts/run_tests.py (20 suites) PASS; python scripts/build_zip.py
(structure, 32-file ZIP integrity and source bytes) PASS; git diff --check PASS.
Installed both exact GroupCompass folders with 32 source-matching files. Existing
folders updated in place with no extra files or backups; no third-party or
SavedVariables writes. No new commit/push; origin/main remains 71d25c9.
Manual native check: /reload > left-click cyan icon > Markers > top checkbox.
Confirm distinct Party member markers / Map markers sections and footer spacing.

## November 4 — 0.11.8 matching headings and map scope

Map markers now uses the same GameFontNormal section-header font as Party member
markers. Label: Map markers — party/raid. Added a visible line directing TomTom
waypoint appearance to Other addons > TomTom settings. Global shape/size/effect/
color controls affect our party/raid map pins only. Existing maps_test verifies
TomTom pins are not duplicated; no TomTom settings or runtime code changed.

Changed in this follow-up: Options.lua, GroupCompass.toc, classic_test.lua
(version), README startup text, status/start/actions/progress notes, manifest,
and this closeout supplement. Previous uncommitted 0.11.6/0.11.7 work preserved.
20 Lua 5.1 suites PASS; structure/ZIP32 integrity and source checks PASS;
git diff --check PASS. Installed both exact GroupCompass folders with32 matching
files, no stale files, removals or backups. No SavedVariables/provider writes.
Manual: /reload > cyan icon > Markers; check matching headings and scope note.
No new commit/push; origin/main remains71d25c9. Native appearance pending.
