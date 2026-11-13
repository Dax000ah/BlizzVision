# Launcher recovery and missing Spoken packs — 0.11.9

## November 4 — 0.11.9 explicit minimap-icon recovery

Tony confirms /gcompass options opens but the minimap button is still unseen.
The addon is enabled and its saved DB has no hide flag. Live screenshot shows
other buttons near our saved225-degree lower-left position; overlap is a plausible
cause, NOT confirmed. Leatrix has Hide addon buttons ON but Enhance minimap OFF
in the last saved settings, so it is not established as the active cause.
No speculative automatic collector override or provider patch was applied.

Options now has a Show minimap icon button beside Waypoints & help, available
from every tab. Explicitly clicking moves only GC to315 degrees (lower-right),
updates its saved position via our Settings, clears its library hover-only hiding
through public ShowOnEnter(false), and calls public LibDBIcon Show. Standalone
fallback uses its own Show. Normal refreshes still respect collector hiding;
this is an explicit recovery action and other addons may reapply hiding later.
No other appearance/route settings are reset. No CVar or SavedVariables file edit.

All20 Lua5.1 suites PASS, including hidden and hover-only recovery, unrelated
settings preservation, ordinary-refresh ownership, fallback and saved position.
Actual Forever TomTom and Leatrix library compositions PASS unchanged; native
frames/collector are doubled. Structure, ZIP32/source/install and diff PASS.
Both exact GC folders are0.11.9. GC-226 OPEN: /reload > /gcompass options > Show
minimap icon, confirm lower-right cyan icon, clicks and reload persistence.
Do not claim the native missing-icon issue resolved until Tony confirms.

Related installation repair: Forever lacked Spoken audio packs. Copied existing
SpokenQuestsAudioAlliance3437 files and SpokenQuestsAudioShared2229 files from
Hardcore, unchanged version2.4.0; all5666 file hashes and TOC references verified.
Both declare Forever16001 and data-module1, supported by installed Spoken Quests
3.8.0 loader. No Spoken source code/settings changes. GC-227 OPEN: fully exit and
reopen Forever to discover folders, then /spq diagnostics or a spoken quest test.
Computer Use was stopped by Tony with Escape; no further game input performed.
Separate Questie missing LibQuestieDB errors seen in log were left untouched.

No new commit/push; origin/main remains71d25c9. Prior0.11.6–0.11.8 work preserved.

### Files changed in this task

- GroupCompass/Options.lua: explicit recovery method and explained footer button.
- GroupCompass/GroupCompass.toc: 0.11.9.
- tests/launcher_test.lua: public library recovery and ownership regressions.
- tests/options_test.lua: fallback button click, setting preservation/persistence.
- tests/classic_test.lua: startup version; README.md: version notice.
- docs/PROJECT_STATUS.md; docs/project-memory/00_START_HERE.md,
  03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md,drive-manifest.json;
  this closeout. Earlier uncommitted feature files remain unchanged by this task.
- Installed both GroupCompass directories:32 matching files each, no backups.
- Added Forever SpokenQuestsAudioAlliance and SpokenQuestsAudioShared:5666 files.

### Commands and limits

python scripts/run_tests.py —20 suites PASS.
python scripts/check_launcher_offline.py <Forever TomTom folder> —PASS.
Same command <Forever Leatrix_Plus_Library.lua> —PASS; actual providers unchanged.
python scripts/build_zip.py —structure/32-file ZIP integrity and source PASS.
SHA-256 copy checks for both GC installs and5666 pack files —PASS.
git diff --check —PASS. No broad tests of Spoken playback or native icon visibility
claimed; those require the restart/click checks above. No orphan runtime modules
or duplicate launcher introduced. New work remains uncommitted.
