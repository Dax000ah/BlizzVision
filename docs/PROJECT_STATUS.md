# Group Compass project checkpoints

## December 1 — 0.14.8 remove map button and authorized publish checkpoint

Tony explicitly requested removing Open world map from Other addons, checking in
all outstanding work and pushing. Removed the button and now-unused map handler
branch; moved Shortest Path settings, TomTom settings and route report up40px and
their error area likewise. Updated real-page regression to require button absence
while retaining all three provider-link success/error checks. Normal map key and
other addon code remain untouched. Includes prior0.14.6/0.14.7 waypoint layout work.

Changed this step: GroupCompass/Options.lua, GroupCompass.toc; tests/options_test.lua,
classic_test.lua; README.md; docs/TESTING.md,PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md. Remaining changed files are
the reviewed waypoint layout/test/design work recorded below.14 total modified
files reviewed; no untracked files, detected credential patterns or temp artifacts.
No obsolete map handler remains; no new dependencies or provider modifications.

Executed python scripts/run_tests.py PASS (23 Lua5.1 suites, two optional-removal
startup replays),45 source/test loadfile checks PASS, build_zip.py structure/
no-orphan/archive integrity/source equality PASS, git diff --check PASS. Before
install all36 Forever files matched0.14.7; all36 now match0.14.8 source/archive.
Native earlier waypoint appearance/arrival and Deneb conversion checks remain OPEN;
no live appearance pass claimed. Reload > Other addons confirms removal visually.

Remote origin is https://github.com/Dax000ah/BlizzVision.git; main verified read-only
at2336a76 before publishing. Local main92afed5 was four commits ahead before this
checkpoint. Commit/push authorized for all legitimate outstanding changes; final
hash and remote synchronization are verified in the closeout. No history rewrite,
backup, SavedVariables-file, other-addon or Drive write.

## December 1 — 0.14.7 one-line labels and no inner scroll box installed

Tony rejected the0.14.6 two-line centered appearance and nested scrolling shown
in his screenshot. Explicit LEFT alignment was missing from the shared waypoint
label helper; now set for all its labels. Saved row uses a single non-wrapping
450px normal-highlight name/zone/coordinates line, with Edit/Navigate/Remove below
and56px spacing. Full owner/location details remain in the existing tooltip.
Permanent rows also use one name/coordinates line and checkbox/Navigate below.

Removed saved-list ScrollFrame and obsolete separate-location FontString. Its
plain content Frame is a direct child of the existing options body, grows for
all visible points and uses only the main page scrollbar. Existing Refresh now
repositions footer/Permanent section and resizes the page from the visible count,
including empty/filter/delete transitions. No new handlers/state stores, data,
provider, retention or navigation changes. Prior0.14.6 work preserved/superseded.

Changed across this UI task: GroupCompass/WaypointUI.lua, PermanentWaypoints.lua,
GroupCompass.toc; tests/waypoint_ui_test.lua,permanent_waypoints_test.lua,
classic_test.lua; README.md; docs/TESTING.md,PROJECT_STATUS.md;
project-memory/00_START_HERE.md,02_DESIGN.md,03_ACTIONS_AND_TODOS.md.
Reviewed final diff/call paths and searched for leftover row.location/inner scroll
references; none remain. No new files or dependencies.

Executed python scripts/run_tests.py PASS:23 Lua5.1 suites and two optional-module
removal startup replays.45 Lua5.1 loadfile checks PASS; build_zip.py structure/
no-orphan/ZIP integrity/source equality and git diff --check PASS. Regression
coverage checks one-line left alignment, no nested ScrollFrame, direct body parent,
list/page growth and shrink/restoration, plus unchanged existing action tests.
Verified all36 installed files matched0.14.6 first; installed0.14.7 and all36 now
match source/archive. Native OPEN: reload and inspect actual text/spacing, one
page scrollbar, all entries and footer movement after add/remove/filter changes.
No live visual pass claimed. No commit/push or other-addon/data/backup/Drive writes.

## December 1 — 0.14.6 readable waypoint rows installed

Tony's screenshot showed long names/locations clipped into142px beside actions,
and ambiguous scope of the nearby other-addon checkbox. Saved waypoint rows now
use450px wrapped name, separate zone/coordinates/owner line and actions below,
with94px row height and a three-row viewport. Permanent names also widen to294px,
wrap and expose location/coordinates on their own line; checkbox/Navigate remain
on the right with64px row spacing. Whole-page scroll height follows new geometry.

Visible headings separate Add waypoints from Saved waypoints. Keep after arrival
has visible text stating it applies to both add buttons above. The other-addon
checkbox is grouped with the saved list, with visible explanation that it filters
the list, compass and quick menu and deletes nothing. No CRUD, selection, saved
data, routing, provider, timer or event-handler changes. No new runtime files.

Changed: GroupCompass/WaypointUI.lua, PermanentWaypoints.lua, GroupCompass.toc;
tests/waypoint_ui_test.lua, permanent_waypoints_test.lua, classic_test.lua;
README.md; docs/TESTING.md, PROJECT_STATUS.md; project-memory/00_START_HERE.md,
02_DESIGN.md,03_ACTIONS_AND_TODOS.md. Started with clean main92afed5; no prior
outstanding changes. Final diff reviewed for clipping geometry and reused handlers.

Executed python scripts/run_tests.py PASS (23 Lua5.1 suites and two optional-module
removal startup replays);45 Lua5.1 loadfile checks PASS; build_zip.py structure/
no-orphan/ZIP integrity/source checks PASS; git diff --check PASS. Updated existing
UI tests verify wrapped names and distinct visible zone/coordinate lines while
retaining action/filter/keep/navigation coverage. Before install all36 Forever
files matched0.14.5; now all36 match0.14.6 source/archive in authorized exact folder.

Native OPEN: reload and inspect long names/coordinates at real game font/scale,
both scrollbars and row/button spacing, visible checkbox scope and existing actions.
Offline layout properties do not establish actual native visual appearance.
No other-addon/SavedVariables-file/backup/Drive writes; no commit or push requested.

## December 1 — local 0.14.5 checkpoint

Tony requested checking in the outstanding waypoint work. Reviewed22 modified
files (no untracked files): consolidated permanent rows/Navigate, Manage waypoints
handoff and clear wording, Keep after arrival for pasted/current-location points,
guarded existing-point conversion, regression tests and documentation. No source
edits during checkpoint preparation. UTF-8/credential-pattern/temporary-file review
PASS; structure/no-orphan and git diff --check PASS. Prior work preserved.

Re-ran python scripts/run_tests.py:23 suites plus both optional-module-removal
startup replays PASS.45 Lua5.1 loadfile checks PASS. Installed TomTom4.4 registry/
callback/reload composition replay PASS with UI pins doubled. Existing0.14.5 ZIP
integrity and all36 source/archive/Forever installed-file comparisons PASS.
Remote main checked read-only at2336a76; local main was92e1c57, three commits ahead
before this checkpoint. No push, fetch, provider/data/backup/Drive writes.

Native arrival/checkbox/reload acceptance stays OPEN in TESTING and active actions.
Deneb's in-game conversion is still unconfirmed; documented keep command remains
the safe manual completion step. This source checkpoint does not claim live
arrival verification or implement the earlier separate VisualNavigation request.

## November 30 — 0.14.5 keep user waypoints after arrival

Tony clarified that user-created permanent points means remain after arrival and
allow manual deletion. Added Keep after arrival (remove manually) checkbox for
both Save my location and pasted Add Waypoint. Defaults unchecked to preserve
existing behavior. Existing TomTomBridge.Add path forwards persistenttrue plus
cleardistance0 only when checked; unchecked follows provider arrival defaults.
No duplicate waypoint store, provider patch, auto-seed or new runtime file.

Exact existing saved BlizzVision point can be converted in place with Keep checked
or `/blizzvision waypoint keep [zone] X Y [name]`. Rebuilds provider default callbacks
with zero clear distance and preserves its arrival distance/UID/ownership/arrow.
Foreign-owned/name collisions rejected; conversion refresh failure rolls back.
Existing Edit preserves settings; Remove deletes normally and does not resurrect.

Deneb Walker is NOT a locked built-in catalog item: removed the draft0.14.4 entry
and its now-unneeded Arathi category/prefix code. Catalog returns to107 unchanged
city/trainer locations. Existing saved selections retained. Native inspection
confirmed personal Deneb at map1417,.271,.588, fromGroupCompass, savedtrue,
cleardistance10. User's keyboard/controller focus changed during attempted UI
conversion, so no mutation/reload was submitted and no conversion success claimed.
To finish that character's point: `/reload`, then
`/blizzvision waypoint keep Arathi Highlands 27.1 58.8 Deneb Walker - First Aid Books`.
This converts the existing point without replacing its route or creating a duplicate.

Changed this follow-up: GroupCompass/TomTomBridge.lua, Waypoints.lua, WaypointUI.lua,
GroupCompass.toc; tests/tomtom_test.lua, waypoint_ui_test.lua, classic_test.lua;
README.md; docs/PERMANENT_WAYPOINTS.md, TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md. Prior0.14.3 UI work remains
uncommitted and preserved. Draft0.14.4-only catalog/test changes were removed.

Checks:23 Lua5.1 suites and two optional-removal startups PASS;45 loadfile checks
PASS. Actual installed TomTom4.4 registry/default callbacks/ReloadWaypoints replay
PASS with native UI pins doubled: kept persistence, rename, same-UID conversion,
failure rollback, foreign collision protection and manual deletion. Native arrival,
checkbox appearance and gameplay reload still OPEN. Structure/ZIP/source checks
PASS. Installed0.14.5 over byte-verified0.14.4 in exact authorized Forever folder;
36 source/archive/install matches. No other-addon, SavedVariables-file, backup,
Drive or Git commit/push writes. Final diff reviewed for redundant draft code.

## November 28 — 0.14.3 waypoint management installed

Started from clean main92e1c57, three commits ahead of tracked origin. Added fixed
Manage waypoints quick-menu footer button opening existing Options.Open("waypoints")
and closing the menu. Kept Recalculate this route; renamed Stop this route to Clear
waypoint route with existing non-deletion/ownership tooltip and behavior. These
route controls remain conditional on our accepted/current route, not foreign guides.

Consolidated the existing Permanent page builder into Waypoints & help below saved
TomTom points and removed its redundant sidebar category. All107 catalog locations
are always listed there, retain grouped titles/all/none/tooltips and selection DB,
and now have checkbox in the Edit column plus Navigate. Parent scroll height grows
to fit the catalog; no second list store or page. SelectSource permanent now validates
catalog existence without requiring quick-menu selection, enabling unchecked direct
navigation. Combat/provider guards and no-TomTom creation remain unchanged.

Changed: GroupCompass/Options.lua, WaypointUI.lua, PermanentWaypoints.lua,
Routing.lua, RouteMenu.lua, GroupCompass.toc; tests/options_test.lua,
permanent_waypoints_test.lua, routing_test.lua, route_menu_test.lua, classic_test.lua;
README.md; docs/PERMANENT_WAYPOINTS.md, TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md,02_DESIGN.md,03_ACTIONS_AND_TODOS.md.
Reviewed final diff and call paths; no orphan Permanent page references found.

Executed python scripts/run_tests.py PASS (23 Lua5.1 suites plus two optional-module
removal startup replays),45 recursive runtime/top-level-test loadfile checks PASS,
python scripts/build_zip.py structure/no-orphan/ZIP integrity/source equality PASS,
git diff --check PASS. Updated coverage exercises real inline options construction,
unchecked permanent Navigate without TomTom or selection mutation, unknown keys,
combat/missing-provider guards and Manage handoff plus retained retry/clear actions.
First suite run exposed a test-only removed-tab expectation, corrected to verify
the consolidated page; final suite passes. All36 installed files matched0.14.2
before install; all36 now match0.14.3 source/archive in authorized Forever folder.

Native OPEN: reload and inspect Manage handoff, inline list/checkbox/hover/Navigate,
small-screen scroll/footer fit, quick-menu updates/reload persistence and real
routes/clear without deleting saved points. No native tests claimed. No other addon,
SavedVariables-file, backup or Drive write; no commit/push requested this task.
Earlier VisualNavigation request is not implemented by these focused UI changes.

## November 24 — local 0.14.2 checkpoint

Tony requested checking in all current work, without a push. Reviewed35 outstanding
files, including the three legitimate new Permanent waypoint module/source-note/
test files. Preserved all earlier Efficiency, warning editor, direct-menu, delayed
PvP metadata, Permanent waypoint and shared visibility-toggle work in this checkpoint.
No temporary artifacts or credential patterns found in the UTF-8 file review;
structure/no-orphan and final diff whitespace checks pass. No source changes made
during checkpoint preparation, only this status receipt.

Re-ran python scripts/run_tests.py: all23 suites plus two optional-module removal
startup replays PASS;45 Lua5.1 loadfile checks PASS; python scripts/check_structure.py
PASS; existing0.14.2 ZIP integrity and all36 source/archive/Forever installed-file
comparisons PASS. Generated ZIPs and ignored local tooling remain outside Git.
Remote main verified read-only at2336a76; local main was7301609 (two commits ahead)
before this checkpoint. No fetch, provider/SavedVariables/backup/Drive write or push.

Native UI check for Permanent page previously passed. Remaining native gates in
TESTING.md and active actions stay OPEN: waypoint toggle appearance/persistence,
live routes/NPC placements, PvP untargeted badges, and warning editor/gameplay.
This is a verified local source checkpoint, not a claim of completed native tests.

## November 23 — 0.14.2 same waypoint toggle in quick menu installed

Kept Show waypoints from other addons in Waypoints & help and added a native
checkbox above Reload UI/Done in the quick menu footer. Uses the same existing
per-character getter/setter; updates both controls through the existing refresh
callbacks and leaves the quick menu open. Fixed footer stays outside the scrolling
destinations; adjusted height budget by32px to preserve small-screen bounds.
No new setting, provider change, file, dependency or route behavior.

Changed this follow-up: GroupCompass/RouteMenu.lua, GroupCompass.toc;
tests/route_menu_test.lua, classic_test.lua; README.md; docs/TESTING.md,
PROJECT_STATUS.md; project-memory/00_START_HERE.md and03_ACTIONS_AND_TODOS.md.
All prior outstanding changes preserved. Reviewed affected layout/callback diff.

Executed python scripts/run_tests.py PASS (23 suites plus two removal startup
replays),45 Lua5.1 source/test loadfile checks PASS, build_zip.py structure/no-orphan,
ZIP integrity and source equality PASS; git diff --check PASS. New menu test covers
click, open-menu preservation, external-setting synchronization and revised screen
height bounds. All36 installed files matched0.14.1 before install and all36 match
0.14.2 source/archive after install to the authorized Forever GroupCompass folder.
Native OPEN: reload and inspect both checkbox locations, matching states, point
filtering, footer fit and persistence. No commit/push, provider/SavedVariables-file,
backup or Drive writes.

## November 23 — 0.14.1 addon-managed waypoint checkbox installed

Added Show waypoints from other addons to Waypoints & help, default off, saved in
the existing per-character waypoint DB. The shared List filter hides managed
TomTom records from our list, sampled compass/Elsewhere entries and right-click
menu. Enabling restores them with sanitized owner labels. Find remains unfiltered
so visibility does not invalidate accepted navigation. Provider points, independent
arrows/map pins, own points and Permanent selections are untouched. No new files,
dependencies, polling driver or provider modifications. Prior work preserved.

Changed this task: GroupCompass/Waypoints.lua, TomTomBridge.lua, WaypointUI.lua,
RouteMenu.lua, GroupCompass.toc; tests/tomtom_test.lua, waypoint_ui_test.lua,
options_test.lua, classic_test.lua; README.md; docs/TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md and 03_ACTIONS_AND_TODOS.md.

Executed python scripts/run_tests.py PASS:23 suites plus two optional-module
removal replays. First run exposed a missing test-facade method; updated the
facade and all checks passed. New coverage includes filtering/restoration,
compass sample counts, owner labels, persistence via reinitialize, real checkbox
callbacks, menu refresh and no provider deletion/destination invalidation.
45 top-level source/test Lua5.1 loadfile checks PASS; python scripts/build_zip.py
structure/no-orphan/ZIP integrity/source equality PASS; git diff --check PASS.
Reviewed final task diff for duplicate handlers, ownership and route regressions.

Verified all36 installed files matched0.14.0 before replacement, then installed
0.14.1 to the authorized exact Forever GroupCompass folder. All36 installed,
source and archive files match. No SavedVariables-file/backup/other-addon writes.
Native OPEN: reload, inspect checkbox placement, show/hide Books Forever and
Questie points across all three surfaces and verify persistence/active route.
No commit, push or Drive mirror write. See TESTING.md for exact manual checks.

## November 23 — Permanent waypoints native UI check

Inspected the running Forever client through the computer-use skill. Opened
`/blizzvision options`, then Permanent waypoints. Confirmed the persistent sidebar,
107-entry count, city/class/profession grouping, working Select all (107), None (0),
individual Stormwind selection (1) and deselection (0), coordinate/detail tooltip,
and scrollbar access to the final Ironforge trainers. No error dialog appeared.
Restored the original empty selection and closed options. No movement, route
replacement, reload, provider edit or source change during this check.

Still OPEN: actual right-click navigation, live reload persistence, old TomTom
point preservation, missing-provider/combat behavior and physical NPC placement.
This follow-up changes only this status, TESTING.md and the active actions notes.
Previously passing offline results remain applicable; no new commit or push.

## November 23 — 0.14.0 Permanent waypoints installed; native checks open

Implemented Tony's completed request: a shared Permanent waypoints sidebar page,
107 individual checkboxes, Select all and None. Checked entries appear directly
in a separate right-click section, updated on selection changes. Defaults empty;
choices persist per character in existing GroupCompassWaypointsDB.permanent.
Nothing is automatically added to TomTom. Unchecking does not stop an active route.

Catalog: two city arrivals and 105 trainer references, 51 Stormwind/54 Ironforge.
Includes class, profession, pet/portal/demon, specialist/weapon and Forever additions.
Read installed QuestieDB Forever1.1.4 metadata only; independently extracted facts,
cross-checked Forever web sources. Stormwind uses expanded Forever coordinates,
not Era percentages. Sources, catalog scope and native-placement limits are in
PERMANENT_WAYPOINTS.md. No runtime Questie dependency or provider code copied.

Permanent route source validates checked stable keys and reuses the existing stock
Shortest Path Navigate path, guards, ownership, retry and stop. No private provider
API, new routing engine or duplicate user-waypoint store. Existing points/settings
and prior uncommitted work preserved. No commit/push or Drive mirror write.

Changed this task: new GroupCompass/PermanentWaypoints.lua and
tests/permanent_waypoints_test.lua; GroupCompass/Options.lua, RouteMenu.lua,
Routing.lua, GroupCompass.toc; scripts/check_structure.py; tests/options_test.lua,
route_menu_test.lua, routing_test.lua, classic_test.lua; README.md;
new docs/PERMANENT_WAYPOINTS.md; docs/TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md, 02_DESIGN.md, 03_ACTIONS_AND_TODOS.md,
04_PROGRESS_AND_DECISIONS.md. Generated dist/BlizzVision-0.14.0.zip.

Executed checks: python scripts/run_tests.py PASS (23 suites and both optional-module
startup replays); 47 Lua5.1 loadfile checks PASS; build_zip.py structure/no-orphan,
archive integrity/source equality PASS; git diff --check PASS. New coverage includes
catalog validity, actual checkbox and shared-page controls, all/none/individual,
saved reload, old-point preservation, live menu filtering/all107 bounded scrolling,
checked-key validation and stock routing/combat/missing-provider/retry without TomTom.

All35 installed Forever files matched0.13.8 before install. All36 now match final
0.14.0 source/archive; only intended PermanentWaypoints.lua added. No provider,
SavedVariables-file or backup writes. One combined documentation/build command was
blocked by automatic policy; direct reviewable patches and separate build succeeded.

Native OPEN: restart Forever, inspect new page/list/scrolling, select SW/IF entries,
right-click golden routes, all/none and reload persistence. Verify old TomTom points
unchanged, absent-provider/combat handling and actual trainer/building/floor locations.
Offline doubles do not prove live NPC placement or terrain paths. Earlier PvP and
warning native gates remain open independently.

## November23 —0.13.8 untargeted PvP badge retry; native cause unconfirmed

Tony clarifies badges/glow appear only after targeting a player. Saved current
threat reportv4 has0 seen/processed plates, no errors; enabled/glow/auto-PvP/class
options ON. Character's base-icon report remains old0.11.25 despite recent save,
so this does not establish the current native failure. Installed0.13.7 matched
archive; PartyMarkers.lua was byte-identical across0.13.1/.3/.6/.7. Tint/enlargement/
glow/flash functions remain line-identical to0.13.1. No provider/CVar edits.

Reproduced a relevant existing defect: plate/class metadata unavailable at the
add event, readable later without a new event, badge stays hidden until a manual
full refresh. Added0.2s retries only while unresolved metadata exists on the existing
class driver. Retry disarms when resolved, plates leave, icons disabled or nameplate
API unavailable. Player nil is diagnosed as unavailable; public/secret eligibility
and native atlas safeguards remain. Threat glow uses its unchanged existing poller.
No new runtime file, driver, dependency or target-selection action.

/gcthreat status now saves/prints base-icon skip/pending scan and public nameplate
CVars/target presence, avoiding the need for separate compass/threat commands.
It still cannot force Blizzard to expose hidden/forbidden/private nameplates.

Checks: offline reproduction before edit confirmed hidden badge until Report;
run_tests.py PASS (22 suites + both removal startups), including late class/player
recovery without targeting, disarm/removal/disable and existing native secret atlas/
PvP effects.45 Lua5.1 syntax checks PASS; build_zip.py structure/no-orphan/archive/
source validation and git diff --check PASS. All35 installed files matched0.13.7
before replacement; all35 now match0.13.8 source/archive.

Changed: GroupCompass/PartyMarkers.lua,ThreatAwareness.lua,GroupCompass.toc;
tests/party_markers_test.lua,threat_awareness_test.lua,classic_test.lua;
README.md; docs/THREAT_AWARENESS.md,TESTING.md,PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md.
Package dist/BlizzVision-0.13.8.zip. All previous outstanding work preserved;
no commit/push/provider/SavedVariables/backup/Drive mirror writes. Read saved
configuration and BetterBlizzPlates code/settings only; did not change them.

Native OPEN: /reload; nearby enemy nameplates, clear target, verify badges appear
and tint/glow/flash remain. If target-only persists, /gcthreat status with no target,
reload save; optionally repeat targeted. Do not call the live issue resolved until
observed. Retry fixes a proven gap, but native symptoms may also involve nameplate
availability or restricted eligibility; the last0-plate capture cannot decide.

## November23 —0.13.7 live warning editor and readable duration

Tony rejects RGB/X/Y tweak-test controls and adds a duration request. Replaced
RGB sliders with the native color picker (live atomic RGB changes; Cancel restores
original). Replaced numeric position sliders and timed Test warning with Edit
warning: persistent silent labeled preview, blue draggable outline and Done on
warning. Size changes open/update it live. Dragging saves existing X/Y fields;
polling cannot reset an in-progress drag. Native picker remains above the preview
without changing its native frame style; preview foreground restores on close.
No duplicate dropdown or preview timer/driver remains. Page is shorter.

Warning duration1–30s defaults5 and holds text after the last confirmed threat,
refreshing while threat continues. Hold alone cannot trigger/repeat sound or
extend its deadline. Death, Cheetah loss/unreadable aspect and warning/module OFF
clear real warnings. Explicit editing is distinct from real threat; Done ends it,
module OFF cancels it, and manual editing works even when monitoring is disabled.
Old saved color/size/position remain; only duration is a new persisted preference.
This supersedes earlier immediate-clear-on-threat-loss/RGB/X/Y/timed-preview notes.

Checks: python scripts/run_tests.py PASS (22 suites + both removal startups);
45 Lua5.1 loadfile checks PASS; build_zip.py structure/no-orphan,ZIP integrity/source
checks PASS; git diff --check PASS. Added drag/poll/coordinate-save, real duration
slider/persistence, hold/expiry without audio, persistent edit/Done, disabled-module
editing, native picker live/cancel and layering/restore tests. Native APIs/frames
are doubled. Previous missing-text issue remains native-open, not claimed solved.

Changed this task: GroupCompass/ThreatAwareness.lua,Options.lua,GroupCompass.toc;
tests/threat_awareness_test.lua,classic_test.lua; README.md;
docs/THREAT_AWARENESS.md,TESTING.md,PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md.
All35 installed Forever files matched0.13.6 before replacement; all35 now match
0.13.7 source/archive. Package dist/BlizzVision-0.13.7.zip. No provider/SavedVariables
file/backup writes; preferences update normally in the running addon. Prior work
preserved; no commit/push or Drive mirror write.

Native next: /reload > Threat awareness > Hunter > Edit warning. Drag blue outline,
use Warning color and live size, Done; verify color Cancel and reload persistence.
Check real Cheetah aggro, duration retention/expiry without sound spam, aspect/death/
OFF clear, supported world/PvP/dungeon inputs. Capture status if text still missing.

## November23 —0.13.6 warning visibility and sound dropdown

Tony confirms hearing Cheetah alarm in combat but no text. Read-only saved config
has valid defaults (text,28px,red,X0/Y180), so the precise native cause remains
unconfirmed. Hardened one shared renderer: foreground fullscreen-dialog layer,
explicit shown/alpha, natural text height, shadow and inherited-font fallback.
Added five-second silent Test warning; temporary updater expires/clears on OFF.
Reportv4 records frame/text/actual visibility,font outcome,bounds,position and
preview state. No inferred/secret threat, trigger/clear changes or fake aggro.

Replaced rotating sound button with the existing Options dropdown, extending
that helper to accept another settings owner. First3 saved sound indices stable;
up to9 additional native SOUNDKIT choices shown only when supported. No new
runtime file/dependency or duplicated dropdown implementation. Dropdown closes
through existing shared-page/hide behavior. Added native visual-check steps.

Changed this task: GroupCompass/ThreatAwareness.lua,Options.lua,GroupCompass.toc;
tests/threat_awareness_test.lua,classic_test.lua; README.md;
docs/THREAT_AWARENESS.md,TESTING.md,PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md.
Prior outstanding work preserved; no Git commit/push or Drive mirror update.

Checks: run_tests.py PASS (22 Lua5.1 suites + two removal startups);45 loadfile
checks PASS; build_zip.py structure/no-orphan,ZIP/source equality PASS; diff check
PASS. Regression exercises real shared sound dropdown/extras/selection/closing,
silent preview/expiry/updater cleanup,foreground/alpha,font failure fallback and
existing threat/clear/saved settings. All35 installed files matched0.13.5 before
replacement and now match0.13.6 source/archive. No external addon or SavedVariables
writes; config inspection was read-only. Package dist/BlizzVision-0.13.6.zip.

OPEN native gate: /reload > Threat awareness > Hunter > Test warning. Confirm
text, choose dropdown sound/Test sound, then actual Cheetah aggro. If still absent,
/gcthreat status during preview/aggro then reload saves display diagnostics. Do
not call the missing-text defect resolved until Tony confirms native visibility.

## November23 —0.13.5 remove left-click RestedXP entry too

Tony extended the shortcut removal to left-click options. Removed the Other
addons > RestedXP settings button, its now-unused slash-handler branch and the
resume-guide blurb. Closed the gap between remaining addon buttons; the launcher
hover no longer advertises removed right-click guide controls. Right-click
RestedXP entry was already removed in0.13.4. Guide integration and standalone
Shortest Path/TomTom/map/report settings are unchanged.

This follow-up changed GroupCompass/Options.lua,GroupCompass.toc;
tests/options_test.lua,classic_test.lua; README.md; docs/NAVIGATION_GUIDE.md,
PROJECT_STATUS.md; project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md,
04_PROGRESS_AND_DECISIONS.md. Existing outstanding work preserved. No commit/push.

Checks: python scripts/run_tests.py PASS (22 suites plus two removal startups);
45 Lua syntax checks PASS; build_zip.py structure/archive/source checks PASS;
git diff --check PASS. Regression verifies no RestedXP entry is constructed in
left-click settings and none appears in right-click lists. All35 Forever files
matched0.13.4 before install and now match0.13.5 source/package. No provider,
SavedVariables, backups or Drive mirror writes. Native check: /reload, inspect
both cyan-icon menus and hover help. Visual acceptance remains open.

## November23 —0.13.4 remove RestedXP right-click shortcut

Removed RestedXP guide controls button and the empty Guides heading at Tony's
request. Tracked quest retains its own heading only when supported. Party and
TomTom direct actions, route controls, footer and guide integrations are unchanged.
Native guide settings remain accessible through left-click Other addons.

Changed this task: GroupCompass/RouteMenu.lua, GroupCompass.toc;
tests/route_menu_test.lua, classic_test.lua; README.md;
docs/NAVIGATION_GUIDE.md, PROJECT_STATUS.md; project-memory/00_START_HERE.md,
03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md. Generated0.13.4 ZIP.
All prior uncommitted Efficiency/threat/menu work preserved; no commit or push.

Checks: focused route-menu test PASS (shortcut absent with provider present/missing,
no empty Guides section, direct actions preserved); python scripts/run_tests.py
PASS (22 suites + both removal startups);45 Lua5.1 syntax checks PASS;
python scripts/build_zip.py and git diff --check PASS. Before install all35 files
matched0.13.3; all35 Forever files now match0.13.4 source/archive. No provider,
SavedVariables or backup writes. Native check: /reload, right-click cyan icon;
confirm no RestedXP controls or Guides heading. Drive mirror not updated.

## November23 — 0.13.3 route readability, inactive icons and Cheetah alarm

Implemented route-list hierarchy after Tony's screenshot: explicit heading/action/
empty row kinds, left-aligned titles with counts, indented gray empty messages
without divider/buttons, larger title/window. Flat actions, reasons/tooltips,
scroll limits and pooled reuse remain unchanged. Research recorded in UI_REDESIGN.md
using Blizzard's Forever menu guide and Google's empty-state guidance.

Efficiency: inactive/missing/unknown icons desaturated and dark; active/partial
buffs colored, with green time on the icon. Sleeping-bag art comes from native
item211527, refreshed when available. Stealth/Shadowmeld excluded; focused class
upkeep remains. Weapons, racial buffs and XP all follow the same state styling.
Prior0.13.2 compact layout/move functionality and outstanding work preserved.

Cheetah alarm is now implemented inside the removable ThreatAwareness module,
using its poller/DB. Only Hunter + confirmed Cheetah + readable NPC threat/tanking
or engaged enemy targeting triggers. Supports target/focus/mouseover/boss tokens
without nameplates; no other-addon patch, auto-cast or secret-value branching.
Clears on aspect/threat loss, death, warning OFF or module OFF. Default red text:
Stun Risk Toggle out of Cheetah;28px, center+180Y, raid-warning sound,10s repeat.
Shared Threat page has enable, editable text/size/X/Y/RGB, sound choice/preview/
mute and repeat0–60 (0 once per threat);1s minimum retrigger throttle. Diagnostic
records current gate/reason, no secret data. PvP/dungeon restrictions may prevent
alarms even when native secret-driven badges turn red. Combat alone is not aggro.
Generic attacker strip/per-distance custom appearance remains separate pending work.

Checks: python scripts/run_tests.py PASS (22 suites + both removal startups);
45 Lua5.1 loadfile checks PASS; python scripts/build_zip.py PASS (structure,
no-orphan runtime, archive integrity and source equality); git diff --check PASS.
New coverage: empty-state hierarchy/reuse, gray/active racial/weapon/XP + item art,
Cheetah class/aspect/death/secret/clear/mute/repeat, absent-plate boss/PvP tokens,
actual text Enter/Escape/sound controls, validation and saved reload. Offline APIs/
frames are doubled; no native gameplay/rendering/sound acceptance claim.

Before install all35 Forever files matched0.13.2; all35 now match0.13.3 source/ZIP.
Only exact GroupCompass install updated. No provider, SavedVariables or backup
writes. No new Git commit/push; earlier work preserved. Drive mirror not updated.
Native next: /reload; right-click menu with empty/populated sections; Efficiency
inactive/active timers/item art; Threat awareness scroll to Hunter and test actual
Cheetah aggro, other aspects/classes, sound/text settings and reload persistence.

Files changed this task: GroupCompass/RouteMenu.lua, Efficiency.lua,
EfficiencyUI.lua, ThreatAwareness.lua, Options.lua, GroupCompass.toc;
tests/route_menu_test.lua, efficiency_test.lua, threat_awareness_test.lua,
options_test.lua, classic_test.lua; README.md; docs/UI_REDESIGN.md,
EFFICIENCY_ALERTS.md, THREAT_AWARENESS.md, TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md,03_ACTIONS_AND_TODOS.md,04_PROGRESS_AND_DECISIONS.md.
Generated dist/BlizzVision-0.13.3.zip. Prior uncommitted0.13.2 changes remain.

## November 23 — 0.13.2 focused, compact Efficiency bar

Tony narrowed scope to weapons, racials, XP and key class upkeep: hunter current
aspect, paladin seal and equivalents for other classes. Removed the broad self-buff
discovery (which admitted Feign Death), extra situational spells and all campfire/
tent tracking/parser/controls. Alternative aspects, seals and buff families share
one indicator; active icon/checked/timer changes in combat without secure action
changes. Combined-family slots are informational; normal action bars switch them.
Single-spell/racial secure self-casts remain. No cast bar, copied HUD or dependency.

Compact native action-button rows replace dashboard lists/headings/ON/OFF/CD
captions. Small group dividers, green buff timers, native cooldowns, stacks and
hover details remain. Existing group toggles/icon20–48/width280–1000/position persist.
Move bar hides settings, drag heading then Done on bar. Shared settings window
is draggable by its header. No redundant frame/handler or new runtime file.

Checks executed: python scripts/run_tests.py PASS (22 Lua5.1 suites and both
optional-module startup replays); all45 source/test loadfile compile checks PASS;
python scripts/build_zip.py PASS (structure/no-orphan, ZIP integrity/source bytes).
Regression covers focused hunter/paladin filters, combat aspect updates, compact
layout, no camp, move/Done/settings drag and existing preferences/secure actions.
Final diff and whitespace reviewed. All35 existing Forever files matched0.13.1
before replacement; all35 now match final0.13.2 ZIP/source. Only exact GroupCompass
install updated; no provider, SavedVariables or backup writes.

Changed: GroupCompass/Efficiency.lua, EfficiencyUI.lua, Options.lua, GroupCompass.toc;
tests/efficiency_test.lua, options_test.lua, classic_test.lua; README.md;
docs/EFFICIENCY_ALERTS.md, TESTING.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md, 03_ACTIONS_AND_TODOS.md,
04_PROGRESS_AND_DECISIONS.md; generated dist/BlizzVision-0.13.2.zip.

Native acceptance OPEN: /reload; check clean rows at actual UI scale, hunter aspect
and paladin seal changes, racial cooldowns, weapon buffs, food/bag/rest states;
resize/group toggles, Move/Done, draggable settings and reload persistence. Offline
frame doubles do not establish native appearance or every Forever spell variant.
No new commit/push; prior53b8fa6 and7301609 stay local (main ahead2). Drive mirror
not updated. Cheetah threat sound/text remains a separate TODO.

## November23 — repository renamed; Hunter's Companion reviewed

GitHub repository renamed in place from Dax000ah/wow_addons to
https://github.com/Dax000ah/BlizzVision . Verified the repository ID is unchanged,
default branch remains main, new URL works and local origin now uses the new
clone URL. Local checkout/install paths remain unchanged. Remote main remains
2336a76; no source push was requested/performed. Prior legitimate outstanding
work was reviewed/scanned and saved locally as53b8fa6 before renaming. All22
Lua suites plus two optional-module startup replays and diff whitespace pass.
No runtime/provider/SavedVariables change in this comparison/rename task.

Reviewed Hunter's Companion1.9.9 actual six-file ZIP in memory; not installed or
executed. Aspect display overlaps; its HUD colors Cheetah red during player
combat. It also covers pet health/focus/happiness/Growl/stance, ammunition and
pet food, which BlizzVision does not. Our scope adds cross-class upkeep/racials,
weapon enhancements, XP/rest/camp, compass/routes and nameplate threat markers.
Our specific Cheetah sound/screen warning remains TODO. No live quality/performance
comparison or copied upstream source. Recommendation: keep the broader module,
use their hunter-specific pet tools rather than duplicate them. Source/version,
observations and limits recorded in EFFICIENCY_ALERTS.md. Documentation updates
this task: that guide, this status and project-memory/00_START_HERE.md. Initial
checkpoint includes earlier33 source/test/doc files; final receipt adds these
status/memory notes only. GitHub rename uses existing Git credential through
in-memory API auth; no token output or file storage. Drive mirror not updated.

## November 23 — recorded hunter Cheetah alert TODO

Documentation-only request: Hunter + confirmed active Cheetah + confirmed aggro
should trigger a red configurable warning and configurable standard WoW sound.
Exact default text: Stun Risk Toggle out of Cheetah. World mobs, PvP players,
dungeon mobs/bosses, clear/disable behavior, anti-spam and API/restriction/native
acceptance cases are captured in the active TODO. No automatic aspect switching.

Changed this task: docs/project-memory/03_ACTIONS_AND_TODOS.md,
docs/THREAT_AWARENESS.md, docs/PROJECT_STATUS.md and
project-memory/00_START_HERE.md. Prior source/uncommitted work preserved.
No source, install, settings, SavedVariables, commit/push or Drive mirror writes.
Verification: documentation review + git diff --check; runtime tests not rerun
because no executable changes. Implementation and native verification remain TODO.

## November 23 — 0.13.1 renamed to BlizzVision

Tony requests BlizzVision to reflect the expanding visibility toolkit. This is
an in-place display/command/package rename: TOC Title/Notes, main settings title,
launcher broker label/text and tooltip, compass demo/hover, startup/status,
route/waypoint/threat messages and advertised help now use BlizzVision.
Primary command /blizzvision shares the existing dispatcher with /gcompass and
/groupcompass. /gcthreat and /gcefficiency remain intact.

Stable compatibility identities retained: GroupCompass folder/TOC, metadata
lookup/event addonName, SavedVariables keys and filenames, global frame/mixin
names, texture paths, LibDBIcon/LDB registration key, TomTom source stamps and
Shortest Path route owner. This preserves enablement, settings, pin ownership and
integration without data migration or a second installed copy. New archive is
BlizzVision-0.13.1.zip with the same single GroupCompass root. No rename of another
addon, user file, provider API or protected efficiency action/layout behavior.

Changed THIS task: GroupCompass/GroupCompass.toc, Core.lua, Options.lua,
RouteMenu.lua, Routing.lua, ThreatAwareness.lua, WaypointUI.lua, Waypoints.lua;
scripts/build_zip.py, check_structure.py; tests/classic_test.lua, core_test.lua,
launcher_test.lua; README.md; docs/TESTING.md, NAVIGATION_GUIDE.md, PROJECT_STATUS.md;
project-memory/00_START_HERE.md, 01_PRD.md, 02_DESIGN.md,
03_ACTIONS_AND_TODOS.md, 04_PROGRESS_AND_DECISIONS.md. Prior UI/Efficiency changes
and untracked files are preserved. No Git mutation, push or Drive mirror write.

Initial checks PASS22 Lua suites plus no-Threat and no-Efficiency startup replays;
structure validation now asserts the new title. Launcher regression asserts
branded labels with the existing registration and DB, Core checks new and old
aliases, startup checks the full branded version message. Final checks PASS:45 source/test Lua5.1 loadfile checks; actual installed
TomTom LibDBIcon/LDB launcher composition with native frames doubled (upstream
library hashes unchanged); structure/no-orphan validation; ZIP integrity and
byte-for-byte source match; whitespace, UTF-8 and credential-pattern review.
Final runtime diff against0.13.0 is labels/help, one primary slash alias and
TOC branding/version only; no redundant handler or new runtime file.

Install complete: verified all35 installed0.13.0 bytes first, checked the same
SavedVariables contract and single GroupCompass package root, replaced the TOC
and seven changed Lua files. All35 Forever files now match
BlizzVision-0.13.1.zip/source. No provider, SavedVariables, backup or folder move.
Source of truth is Documents/git/Wow_Addons/wow_addons-checkout; the Forever addon
folder receives validated package bytes, not direct development edits. Git status
was inspected before coding and showed prior UI/Efficiency work uncommitted.
That work was preserved; no fresh checkpoint or GitHub push was made. Latest
pushed checkpoint remains2336a76. Earlier native Efficiency/UI acceptance was
still open before this rename and remains open. Native acceptance: restart, verify
new AddOns/options/tooltip/chat name and alias commands, retain saved preferences,
waypoints, icon position and route behavior. Existing native gates remain open.

## November 23 — 0.13.0 Efficiency Alerts implementation

Tony clarified the new bar should resemble Forever's built-in paladin aura bar,
track buffs/upkeep (not normal attacks/heals), racial availability, weapon buffs,
XP/rest opportunities, independent cooldown/buff timers, group toggles and sizing.
Researched native StanceBar/SmallActionButton templates and Blizzard's published
racial, camping/Legacy and hotfix notes. Full inventory, primary links and limits:
EFFICIENCY_ALERTS.md. User's earlier pause was honored before implementation;
these later requirements and clarified answers authorize this new scope.

Implemented optional Efficiency.lua public-data model/catalog and EfficiencyUI.lua
secure spell bar, separate GroupCompassEfficiencyDB. Learned class/family spells
plus native IsSelfBuff discovery, localized Racial subtext/race-name candidates,
rank deduplication, self-cast secure click attributes. Native small paladin-style
button art/checked state/white-vs-.4 usable state and native cooldown widget;
restricted usability uses native color selection and duration objects stay opaque.
Green B is active-buff time, native dark swipe/CD is spell cooldown, amber CD is
Camp Tent reuse; stack counts and rested-XP reserves are separate. Own form/aura
selection uses the native shapeshift-form state when no buff aura is published.
No automatic aspect switching, threat-driven casting, combat rotation suggestions,
new threat alarms/list/per-band styles, provider changes or Edit Mode injection.

Independent groups: Racials, Class buffs & upkeep, Weapon enhancements, XP & rest,
Camp benefits. Includes temporary stones/oils/poisons/imbues via enchant API,
main/off-hand weapons only; shields/frills/permanent scopes excluded. XP includes
positive food-XP evidence, bag stack target, rested pool and tent eligibility/reuse.
Camp class equivalents satisfy reminders. Unknown/restricted data, unresolved
combined Camping and unverified food effects do not create false missing alerts.
English-only XP/camp aliases and new-racial name fallbacks remain a localization
limit; native spellbook labels and known group-family names are localized.
Inventory ownership/nearby camps/placement legality are not inferred; those
reminders are informational, not clickable consumable-use automation. No claim
that this covers unknown future seasonal XP bonuses. Legacy is explanatory,
not a fake timer or automatic talent choice.

New peer page: GC left-click > Efficiency Alerts, or /gcefficiency. Defaults ON;
icon20-48px, width280-1000px with wrapping; Move bar mode shows blue selection
and enables title drag, right-click title opens its settings. Position/preferences
persist. Protected layout/visibility/action changes defer until combat ends.
Diagnostic report or /gcefficiency status captures learned names, API failure
counts/last error, locale, unknown states and native-art support; saved on reload.

Changed files THIS task (prior 0.12.0 UI/diagnosis changes preserved):
- New: GroupCompass/Efficiency.lua, GroupCompass/EfficiencyUI.lua,
  tests/efficiency_test.lua, docs/EFFICIENCY_ALERTS.md.
- Modified: GroupCompass/Core.lua, Options.lua, GroupCompass.toc;
  scripts/check_structure.py, run_tests.py; tests/classic_test.lua,
  options_test.lua; README.md; docs/TESTING.md, PROJECT_STATUS.md;
  project-memory/00_START_HERE.md, 01_PRD.md, 02_DESIGN.md,
  03_ACTIONS_AND_TODOS.md, 04_PROGRESS_AND_DECISIONS.md.

Offline verification: focused efficiency test PASS; complete
`python scripts/run_tests.py` PASS22 suites, plus startup replay separately
without Threat and without Efficiency. Coverage includes legacy adapters,
new self-buffs, both example races, rank dedup, active/unknown/error cases,
weapon vs shield, equivalent/combined camp buffs, food tooltip XP proof, restricted
stacks, tent cooldown/rest eligibility, native duration/color handoffs, secure
attributes, combat deferral, preferences and saved diagnostic persistence.
`loadfile` Lua5.1 compilation PASS45 source/test files; structure and whitespace
checks PASS. `python scripts/build_zip.py` PASS structure, no orphan runtime files, ZIP
integrity and byte-for-byte source match (dist/GroupCompass-0.13.0.zip).
Final review includes native template initialization/click inheritance, public-
data/secret guards, deferred protected mutations, state reset/reuse, saved false
and separate modules. UTF-8/credential-pattern review PASS28 current changed/new
files (includes pre-existing work); no obsolete alternate handler or dependency.
Install completed: verified all33 old installed bytes against0.12.0 first;
replaced TOC, Options.lua and Core.lua, added Efficiency.lua/EfficiencyUI.lua.
All35 Forever GC files now match0.13.0 source/archive. No third-party addon,
SavedVariables, backup or parent-directory writes. Full client restart required
for reliable new TOC/SavedVariables loading. Earlier work remains uncommitted;
no new Git mutation or remote push.

Native acceptance remains OPEN: actual paladin art/secure click execution,
all class/race spell discovery, resource/restricted states, food/camp spell labels,
placement/wrapping/fonts and saved reload/position at user UI scale. Full steps
at top of TESTING.md. Do not claim live rendering or comprehensive per-item
acceptance from offline doubles. Existing route and PvP threat acceptance gates
remain open. No commit/push or Drive mirror write requested in this task.

## November 22 — map-click route diagnosis (no runtime change)

Tony reports Alt+right-click stopped making golden paths after addon removal and
GC UI changes. Audited the actual Forever install: ShortestPathForever1.45.2,
TomTom4.4.1, OpenMap0.8.12, GroupCompass0.12.0. All168 SPF manifest files exist;
all33 installed GC files match0.12.0. SPF exports compatible API2/minor7. No
required missing provider was found. RXPGuides folder is absent; that removes
RestedXP integration, not manual map/TomTom journey support. Some old character
AddOns.txt files disable SPF/TomTom/GC, so actual loaded-character enablement is
not proved by disk inventory.

Last saved account settings: journey=true, journeyKey=shift, tomtomFollow=false,
worldMapMarks=true. TomTom's default profile has no map-click overrides; current
installed defaults are clickcreate=true/create_modifier=A. TomTom's floating
arrow is disabled, but this version still sets its arrow target while hidden.
SPF mapRoutes=false controls dock/boat overview lines, NOT golden walking paths;
do not change that setting as a purported walking-path fix.

Installed JourneyInput.lua directly establishes:
- Shift+left-click on empty valid map canvas plans a journey with saved Shift key.
- Alt+right-click is TomTom's waypoint gesture, not SPF's direct route gesture.
- If Journey key is changed to Alt, Alt+LEFT plans; Alt+RIGHT is SPF's road/wall
  report gesture when received by its canvas (TomTom may consume it first).
- SPF's TomTom follower returns immediately with tomtomFollow=false. Thus a newly
  created TomTom pin does not automatically request a journey in the saved config.

Actual installed JourneyKey/JourneyKeyDown/OnCanvasClick functions were replayed
with Lua5.1 doubles and no GC namespace: PASS saved Shift-left route, ignored
Alt-left/right, and configured Alt-left route/right report. All21 GC regression
suites plus no-module startup PASS. Recent UI diff changes no world-map click
handlers; Routing.lua, Maps.lua, TomTomBridge.lua and Waypoints.lua are unchanged
from checkpoint2336a76. Saved journal has only the already-known clientTitle
secret-string error; no fresh failure was captured, so it does not establish
this click failure. No source/provider/SavedVariables edits or settings changes.

This configuration explains the reported gesture. Native confirmation remains:
try Shift+left-click on a reachable empty spot, and check whether Alt+right still
creates a TomTom pin. To retain manual selection, choose the point directly in
GC's right-click menu. For automatic pin-following, /path > Guidance > Follow
TomTom's arrow ON (TomTom Automatically set waypoint arrow must remain enabled).
Do not silently enable followers; that changes routing preferences. To prefer
Alt for direct routes, Guidance > Key to plan a journey > Alt, then Alt+LEFT.
If Shift-left also fails, get a fresh /path report from that failed state and
confirm current-character addon enablement; do not assume this diagnosis covers
an untested route-planning/rendering failure. Live answer requested and pending.

## November 22 — 0.12.0 shared settings UI installed; native checks open

Before UI edits, reviewed all 18 legitimate outstanding files for temporary/
credential artifacts, ran all 21 suites plus no-module startup, structure and
whitespace checks, fetched remote state, committed `2336a76` and pushed main
(including `904d057`). Main synchronized before implementation. This satisfies
Tony's explicit initial checkpoint/push request. New UI work remains local and
uncommitted; no subsequent push.

Research selected a persistent labeled left-side category list instead of five
crowded top tabs, icon-only guessing or unnecessary tree hierarchy. Actual
Forever SettingsPanel uses left categories/right content. Primary sources,
alternatives, exact requested threat extensions and limits are documented in
[UI_REDESIGN.md](UI_REDESIGN.md), created before runtime edits.

Implemented and installed 0.12.0:
- One 780x700 shell, auto-fit to smaller screen, five icon+text peer pages with
  independent content scroll: Compass, Markers, Waypoints & help, Threat awareness,
  Other addons. Waypoint/threat slash entries reuse the same shell; category
  navigation remains visible, with common Done/X/Escape.
- Target-mob Symbol/Color/Size/preview inline on Markers; removed old Customize
  popup/handler. Dropdowns close on page/window change and escape scroll clipping.
- Flat right-click destinations with group headings/dividers and direct member/
  point rows, bounded scrolling for long lists, no drilldown or Back action.
  Existing hover help, missing/combat reasons, ownership, retry/stop and Reload UI
  preserved.
- Open world map and TomTom links moved to Other addons alongside existing native
  settings/report links. Waypoint Save/paste/Edit/Navigate and module preferences
  remain intact; no saved schema, provider API, dependency or threat-display changes.
- Alarms, attacker strip and per-distance appearance controls are documented NEXT
  PHASE, not implemented. Secret targeting cannot drive Lua filtering or sounds;
  confirm public trigger/override behavior before implementing those features.

Files changed in this phase:
- Runtime: GroupCompass/Options.lua, RouteMenu.lua, WaypointUI.lua,
  ThreatAwareness.lua, GroupCompass.toc (version only).
- Regression: tests/options_test.lua, route_menu_test.lua, waypoint_ui_test.lua,
  threat_awareness_test.lua, classic_test.lua (loaded version).
- Documentation: README.md, docs/UI_REDESIGN.md (new), TESTING.md,
  THREAT_AWARENESS.md, NAVIGATION_GUIDE.md, PROJECT_STATUS.md; project-memory
  00_START_HERE.md, 01_PRD.md, 02_DESIGN.md, 03_ACTIONS_AND_TODOS.md,
  04_PROGRESS_AND_DECISIONS.md. Drive mirror not written.

Checks completed:
- `python scripts/run_tests.py`: PASS all 21 Lua 5.1 suites + startup replay with
  optional ThreatAwareness removed. Includes real hosted-page composition,
  missing TomTom, repeat entry/reuse, small-screen fit, moved links, direct
  destination selection, bounded large list/recycling, waypoint and threat regressions.
- Lua 5.1 `loadfile` compilation: PASS all 42 runtime/test Lua files.
- `python scripts/build_zip.py`: PASS structure, no orphan runtime files, ZIP
  integrity and byte-for-byte source match, dist/GroupCompass-0.12.0.zip.
- `git diff --check`: PASS. Final runtime review found no obsolete popup,
  drilldown handler or redundant provider wrapper remaining. No third-party changes.
- Install: verified all 33 prior installed files against 0.11.29 archive before
  writing; replaced only TOC and the four changed Lua files. All 33 installed
  Forever files now match 0.12.0 source/archive. No backups, SavedVariables,
  unrelated addon or parent directory writes.

Tony: `/reload`, left-click cyan icon, switch all five pages, scroll Markers and
check inline preview/dropdowns. Save/paste/edit/navigate a waypoint and reload to
verify persistence. Test right-click direct destinations and Other addons links.
Verify threat effects still behave in a BG. Native layout, scroll/input/provider
handoffs, reload persistence and prior threat acceptance remain unverified here;
offline doubles cannot establish actual WoW rendering. See the current section
at the top of TESTING.md; older popup/Back instructions below are historical.

## November 19 — 0.11.29 doubles close-icon flash speed

Tony requests faster flashing. The pulse period is now0.4s, with0.2s bright/dim
phases instead of0.4s phases. Existing poll, size, secret-target masks, opacity,
range bounds, glow and saved flash preference are unchanged. Adjusted the timed
regression; it failed on the previous implementation at0.2s before the change.

Changed: ThreatAwareness.lua (one timing expression), GroupCompass.toc,
tests/threat_awareness_test.lua, tests/classic_test.lua, README, testing/module
notes, status and memory start/actions. Earlier outstanding work preserved;
no commit, push, new dependency/handler/runtime file or provider change.
Final checks: python scripts/run_tests.py PASS (21 Lua 5.1 suites plus no-module
startup); Lua 5.1 loadfile compilation PASS (42 files); python scripts/build_zip.py
PASS (structure, ZIP/source integrity); git diff --check PASS. Reviewed the runtime
delta against0.11.28: one timing expression plus version metadata. No obsolete or
duplicate code introduced. Verified all prior installed bytes before replacing
only ThreatAwareness.lua and TOC; all33 Forever GC files now match0.11.29 source/
archive. No other addon, backup or SavedVariables writes. Native timing remains
a manual check after /reload; no live rendering claim.

## November 19 — 0.11.28 larger red badges and close-range flash

Tony requests slightly larger red icons and flashing in range. Chosen behavior:
red badge38px (normal32), image34px (normal28); flash only when a readable whole
distance bracket is within Red within, default15 yd. Unknown/far/crossing ranges
stay steady. Red within is an estimated close-distance band, not enemy spell
range. The class image/ring alternate 1/.35 alpha every0.4s, leaving the halo
steady. New default-on flashInRange checkbox lives in Threat awareness; glow
and flash are independent. Legacy flash/danger fields remain retired.

Forever's size/scale/animation setters reject secret inputs. A fixed-size module
layer therefore displays the larger class icon, using native alpha masks from
the same targeting boolean as the red color. No secret inspection or secret
layout arguments. Sprite texture/crop or opaque class atlas is copied through
native setters. Existing polling supplies a public phase; no new timer, event
handler, animation group, runtime file or dependency. The optional module still
owns all new regions and state. Teardown restores base icon/border alpha and
hides the larger layer, including module OFF and plate reuse.

Regression first failed on the old renderer's absent enlargement. Tests now
cover dimensions, flash phases/bounds/unknowns, yellow-size restoration, native
alpha and atlas handoff, frame reuse, glow independence, module/plate cleanup,
visible checkbox and saved false. Tests use native API/frame doubles; actual
secret display, timing and popup layout still require Forever verification.

Changed this follow-up: ThreatAwareness.lua, GroupCompass.toc,
tests/threat_awareness_test.lua, tests/classic_test.lua, README, docs/TESTING.md,
docs/THREAT_AWARENESS.md, status and memory start/actions. Earlier outstanding
work is preserved. No commit, push, third-party edits or Drive mirror write.
Final validation: python scripts/run_tests.py PASS (21 Lua 5.1 suites and
no-module startup replay); Lua 5.1 loadfile compilation PASS (42 source/test
files); python scripts/build_zip.py PASS (structure, archive integrity and source
bytes); git diff --check PASS. Reviewed this module's delta against the 0.11.27
archive, including cleanup and secret-data paths; no obsolete alternate handler
or runtime file introduced. Reverified the previous installed 0.11.27 before
replacing only ThreatAwareness.lua and TOC. All 33 Forever GC files match the
0.11.28 archive/source. No other addon, SavedVariables or backup writes. Reload
and perform the native check above; actual appearance/timing remain open.

## November 19 — report schema 3 loaded; tentative positive targeting feedback

Latest capture now has schema 3, seen/processed/effects/nativeTargeting 0, an
empty skipped table, errors 0, restricted 830 cumulative, and latest issue target
of unit restricted. This confirms the new module/report format loaded, but no
nameplates were available to the scanner at the capture instant. It does not
verify either a successful native targeting-color call or a failed one.

During inspection Tony says "I THINK IT IS WORKIGN". Treat this as tentative
positive visual feedback, not confirmation of both directions of the transition.
Leave runtime unchanged. Remaining simple check: enemy selects player -> red,
switches away -> yellow. Glow remains steady. Do not request another diagnostic
capture unless the problem persists or returns. No new source/install/settings
changes or runtime tests; status/actions notes and git diff --check only. No
commit, push or Drive mirror write.

## November 19 — second threat capture still uses report schema 2

Tony's next saved capture has processed plates 6, effects 5, ranges 6 (item
probes), publicly targeting player 0, unknown target 1, errors 0, restricted
4436 cumulative, latest issue target of unit restricted. This establishes that
the older module processed units and drew effects at capture, unlike the earlier
zero-active snapshot. It does not prove visible glow color or targeting state.

The saved report still says version 2 and lacks seen/skipped/native-target fields.
The installed 0.11.27 module produces schema 3. Reverified all 33 Forever files
against the 0.11.27 archive: identical. This is an older-format capture, not live
acceptance of the native targeting-color change. A likely ordering is report
before the reload that loaded the new source; the exact session order is unknown.
Requested a fresh /gcthreat status after the completed reload, check Threat scan
appears, then reload to save. No new source/install/settings change or runtime
tests in this turn; documentation diff check only. No commit/push/Drive write.

## November 19 — 0.11.27 native display of restricted targeting

Read the requested account GroupCompassThreatDB.report after Tony said saved:

```text
enabled true; plates 0; effects 0; ranges 0; targeting 0; targetingUnknown 0
errors 0; restricted 9365; lastIssue "target of unit: restricted data"
```

Restrictions are cumulative; zero active plates/effects describe the capture
instant, not the whole session. This establishes that the targeting check returns
restricted values during the session. It cannot prove all those results were
target checks or explain the zero-active snapshot. The old generic query guard
discarded the secret boolean, so it could never choose red on those results.

Version 0.11.27 forwards that value only to Blizzard's secret-capable native
color/alpha selectors, then into texture setters and the existing temporary tint.
No comparison, identity lookup, extraction, secret serialization or provider
change is involved. Failed calls do not forward their error as a boolean; missing
native helpers and other unavailable results remain yellow. Public targeting
keeps its existing YOU/red behavior. Native-only targeting says Target shown by
icon; the report does not claim a public targeting fact. Glow OFF retains the
target border; module OFF clears all tint and polling. No flash was added.

Report v3 adds seen/processed/skipped counts, restriction presence and native
target-icon counts. Eligibility/forbidden guards are unchanged. This diagnoses
future zero-active captures without guessing. The regression failed before the
change and passes with opaque values/native doubles, covering RGB/alpha handoff,
no secrets in saved report, base-refresh preservation, missing/failing APIs,
secret-error rejection, glow OFF, module OFF and eligibility skip reasons.

Changed this follow-up: ThreatAwareness.lua, GroupCompass.toc,
tests/threat_awareness_test.lua, tests/classic_test.lua, README, docs/TESTING.md,
docs/THREAT_AWARENESS.md, this status and memory start/actions. Earlier outstanding
work is preserved. Native red transitions remain open; no commit/push, external
addon changes, SavedVariables edits or Drive mirror write.

Final verification: python scripts/run_tests.py PASS (21 Lua 5.1 suites and
no-module startup replay); Lua 5.1 loadfile compilation PASS (42 source/test
files); python scripts/build_zip.py PASS (structure, ZIP integrity and exact
source bytes); git diff --check PASS. Reviewed the source delta against the
0.11.26 archive, including the untracked experimental module. No new runtime
files, handlers, polling loop, saved setting or dependency. Installed only the
changed ThreatAwareness.lua and TOC after verifying the previous 0.11.26 bytes;
all 33 Forever GC files match 0.11.27. No backups or other addon writes. The
compass position/facing warning is separate and is not changed by this fix.
Reload and test native enemy target transitions; live red/glow remains open.

## November 19 — red targeting glow still unconfirmed

After confirming base icons, Tony reports no red effect and asks about glow and
flash. Account GroupCompassThreatDB has enabled/glow/distances/pvpBar/aggro ON,
thresholds 15/30, but no saved module report. Current implementation uses a steady
yellow halo and a stronger red border/halo only when readable UnitIsUnit on the
nameplate target confirms player targeting. Unknown target data stays yellow.
There is no flashing animation in the current build; the earlier distance pulse
was removed in 0.11.24. Do not claim red/target availability from icon success.

Requested /gcthreat status while enemy-player icons are visible, then /reload to
save the module report. Its target-unknown/effect/restriction counts distinguish
blocked targeting from missing effects. Focused threat_awareness_test.lua passes
under Lua 5.1, including target colors, unknown data and steady halo behavior;
native glow/red behavior remains open. Status/actions notes only; no runtime,
provider, settings, install, commit or push change.

## November 19 — Tony confirms 0.11.26 enemy class icons work

After installation and the requested retest, Tony reports: "ok it's working now".
Record native confirmation of the previously missing enemy class icons in
Forever. The pre-fix Warsong Gulch capture established class restricted on four
eligible plates; the display-only native class-atlas change is now confirmed
visually by Tony. No new post-fix diagnostic capture was inspected in this turn.

This closes the missing-player-icon check; earlier requests below are historical.
Do not generalize the confirmation to glow/target transitions, distance accuracy,
every class, plate reuse, party restoration, or all instances. Those remaining
checks stay active. Updated README, testing/module notes and memory start/actions;
no runtime/install/settings changes, commit, push or Drive write. Documentation
only: git diff --check passed; no runtime tests rerun after this confirmation.

## November 19 — 0.11.26 display restricted enemy classes natively

Read Tony's fresh saved hunter capture, WoW 1.60.1 build 70959, Warsong Gulch:

```text
Class icons: enemy (instance pvp); enabled on; auto PvP on; enemy nameplates on.
Icon scan: plates 4; drawn 0; shown 0; visible 0; transparent 0; texture coords available; skipped: class restricted 4.
```

This confirms that the complete scan reaches eligible enemy player plates but
their UnitClass token is secret. The previous public-only sprite-table lookup
deliberately skipped those classes. Version 0.11.26 adds an enemy-only display
path using Blizzard's [GetClassAtlas helper](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_SharedXML/SharedConstants.lua)
and [native SetAtlas secret-capable argument](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleTextureBaseAPIDocumentation.lua).
The helper formats the opaque string for display; no identity lookup, comparison,
cache, extraction, GUID workaround or provider change is used. Existing public
sprite icons, party behavior and all eligibility/forbidden guards are preserved.
Returning a reused marker to public class data restores its original texture/crop.
Native display failures hide the marker and are counted; status now also counts
native class icons, without reporting their values. Threat halo/tint reuse is
unchanged. Actual secret formatting/rendering still requires a live BG test.

The regression failed against the old renderer (class restricted, zero drawn),
then passed after the change, using opaque helper/texture doubles. It covers
successful handoff, helper failure, missing texture method/helper, sprite reuse,
and NPC exclusion. This is offline verification, not native acceptance.

Changed this follow-up: PartyMarkers.lua, GroupCompass.toc, party_markers_test.lua,
classic_test.lua, README, testing/module notes, status and memory start/actions.
Earlier work remains preserved. No commit, push or Drive mirror write.

Verification: python scripts/run_tests.py PASS (21 Lua 5.1 suites and no-module
startup replay); Lua 5.1 loadfile compilation PASS (40 flat source/test files);
python scripts/build_zip.py PASS (structure, archive integrity and source bytes);
git diff --check PASS. Reviewed the affected renderer and final diff: no new
runtime files, state or dependency, and no obsolete alternate renderer introduced.
Installed only the two changed GC runtime files into Forever after verifying
all previous installed bytes against 0.11.25. All 33 installed files now match
the 0.11.26 archive/source. No other addon or SavedVariables file was written.
Reload and perform the BG test in the active actions; native acceptance is open.

## November 19 — totem-only icons reported; fresh player capture needed

Tony confirms seeing icons above totems but not enemy players. Read-only checks
found BetterBlizzPlates v2.2.5b with its saved totemIndicator ON, test mode OFF,
and classIndicator OFF. Totem icons may therefore belong to BBP; visual ownership
has not been established. GC class badges require UnitIsPlayer and do not draw
class badges for NPCs. Its separate targeted-mob symbol can mark an attackable
non-player target, including a totem. Do not infer that GC class filtering works
in the native BG from the totem observation.

All 33 installed Forever GC files still match source 0.11.25. The latest hunter
saved tracking report still identifies 0.11.24 and the previously recorded three
group plates/zero icons. The newer saved-file timestamp does not make that stored
capture a new diagnostic. Request /reload, then /gcompass status with a nearby
enemy player's overhead health bar visible; paste the output or reload again to
save it. Native resolution remains open. No runtime/provider/settings changes.

Re-ran python scripts/run_tests.py: all 21 Lua 5.1 suites and the no-module startup
replay PASS. This verifies offline behavior only. Existing outstanding work is
preserved; this follow-up changes status/actions notes only. No commit, push or
Drive mirror write.

## November 18 — 0.11.25 full nameplate collection scan

Found the live 0.11.24 capture in Visionless-Beastmaster's per-character saved
file and its automatic backup. Both contain the same Arathi Basin report on
WoW 1.60.1 build 70959. They are copies of the latest capture, not a full history
of both matches. The decisive lines are preserved here:

```text
Class icons: enemy (instance pvp); enabled on; auto PvP on; enemy nameplates on.
Icon scan: plates 3; drawn 0; shown 0; visible 0; transparent 0; texture coords available; skipped: group member 3.
```

The capture confirms mode/settings and class textures were available, while the
old scan visited three group members and drew no icons. It does not contain the
raw collection keys, or prove that an enemy frame was available at that instant.
It separately reports player facing unavailable and 14 unavailable members;
that limits compass bearings and is not changed by this patch.

Inspection found both PartyMarkers and ThreatAwareness use ipairs on the native
nameplate table. That assumes a dense array and silently stops at its first gap.
Blizzard's [Forever nameplate driver](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_NamePlates/Blizzard_NamePlates.lua)
uses pairs for this collection. New regression fixtures put three group entries
before a hole, then an enemy later. Both old scans failed. A keyed collection
also failed. Switching those two scans to pairs passes both fixtures, preserving
all eligibility, secret/forbidden guards and color/cleanup behavior. No provider
or third-party changes, no forbidden-frame bypass and no new dependency.

This fixes a reproduced scanning defect and is a plausible explanation for the
live capture. Native causality and visible BG icons remain unconfirmed until the
next test. Reload 0.11.25 and check a nearby enemy in a BG. If still absent,
capture `/gcompass status` again so the complete scan can be assessed.

Changed this follow-up: PartyMarkers.lua, ThreatAwareness.lua, GroupCompass.toc,
tests/party_markers_test.lua, tests/threat_awareness_test.lua, tests/classic_test.lua,
README.md, docs/TESTING.md, docs/THREAT_AWARENESS.md, this status file, and project-
memory start/actions files. Earlier outstanding work is preserved. No commit,
push or Drive mirror write.

Both new regressions were run against the old code and failed before the fix.
Afterwards `python scripts/run_tests.py` passes all 21 suites plus the no-module
startup replay. Lua 5.1 loadfile compilation passes for 42 source/test files.
`python scripts/build_zip.py` passes structure, ZIP integrity and source-byte
checks, and `git diff --check` passes. All 33 installed Forever GC files match
0.11.25 after the previous install was verified against the 0.11.24 archive.
No other addon or SavedVariables files were written. Native retest remains open.

## November 17 — 0.11.24 yellow/red enemy icon and separate PvP distance bar

Tony authorizes the requested appearance now and will capture diagnostics in a
later BG. Base enemy class badges now have a yellow border. The optional module
adds a small steady yellow halo and a stronger red halo/border only on confirmed
targeting. Unknown target data remains yellow and says Target unknown. A removable
enemy tint survives normal class-marker refresh and clears on module off, plate
reuse, group mode and missing markers. Party class colors remain authoritative.

A separate thin PvP distance bar uses red within 15 yd, yellow up to 30 yd, green
beyond 30 yd, and gray unknown. Brackets crossing a boundary stay yellow. Red within
and Yellow up to sliders enforce 5–45 yd limits and red below yellow. Independent
bar/text/glow toggles remain in the linked Threat awareness window. NPC aggro
logic and above-name positioning are unchanged. The old distance-triggered pulse,
animation and single slider were removed. Existing danger distance migrates to
the yellow threshold, and obsolete danger/flash fields are retired. No new files
or required dependencies. No third-party addon or saved waypoint changes.

Changed in this follow-up are PartyMarkers.lua, ThreatAwareness.lua, Options.lua,
GroupCompass.toc, tests/threat_awareness_test.lua, tests/party_markers_test.lua,
tests/options_test.lua, tests/classic_test.lua, README.md, docs/THREAT_AWARENESS.md,
docs/TESTING.md, this status file, and project-memory start/actions files. Existing
outstanding work is preserved. No new commit, push or Drive mirror write.

The missing BG class-icon issue remains unresolved. Eligibility and data-access
guards are unchanged. This style update does not establish that the base icons
or targeting data work in Tony's BG. Capture Class icons and Icon scan from
`/gcompass status` next battle, plus `/gcthreat status` for the new bar/halo.
Native appearance, target transitions, range bands, popup layout and persistence
remain open.

Passed `python scripts/run_tests.py` (21 suites and the no-module startup replay),
Lua 5.1 compilation of all 42 source/test files, `python scripts/check_structure.py`,
`python scripts/build_zip.py` (integrity and source match), and `git diff --check`.
Regression coverage includes independent icon/bar colors, threshold boundaries
and crossings, unknown data, no pulse animation, steady halo reuse, tint retention
across base refreshes, party plate reuse, off-state cleanup, slider bounds/order,
legacy migration, and in-memory saved reload. All 33 installed Forever GC files
match 0.11.24, after validating the prior 0.11.23 install. No other addon or
SavedVariables file was written by installation. `/reload` loads the update.

## November 17 — 0.11.23 class-icon diagnostic capture

Tony confirms V shows enemy health bars in the BG but GC icons remain absent.
This establishes the need to inspect our marker path, without assuming why it
fails. `/gcompass status` now refreshes that same path and prints Class icons and
Icon scan lines with mode/context, settings, live enemy-nameplate CVar, detected
plates, drawn/shown/visible/transparent counts, texture table availability and
specific rejection reasons. Restricted data is labeled without printing secret
values. Refresh errors identify their stage. The existing per-character
GroupCompassTrackingReport saves the fresh capture after reload/logout. No new
saved variable, handler, runtime file, dependency or third-party change.

This is diagnostic instrumentation, not a confirmed fix. No enemy eligibility
or visual styling rule was relaxed. Capture both lines with nearby enemy bars
visible, and note whether running status alone makes icons appear. If copying
chat is inconvenient, reload after capturing and notify us to read the saved
report. The native missing-icon issue stays open until the capture identifies
its cause and a fix passes native verification. No commit or push.

Changed in this follow-up are PartyMarkers.lua, Core.lua, GroupCompass.toc,
tests/party_markers_test.lua, tests/core_test.lua, tests/classic_test.lua,
README.md, docs/THREAT_AWARENESS.md, docs/TESTING.md, this status file, and
project-memory start/actions files. All prior work is preserved.

All 21 Lua suites (including report skip/error/visibility cases and Core saved
capture), the no-module startup replay, 42 Lua syntax checks, structure and
ZIP/source validation, and git diff --check passed. All 33 installed Forever
GC files match the 0.11.23 archive after verifying the prior 0.11.22 install.
Native capture and a confirmed missing-icon fix remain pending.

## November 17 — missing class icons in battleground, live visibility unresolved

Tony reports no enemy class icons in a battleground and clarifies that only
names are visible, without overhead health bars. Read-only saved-file checks
show GC showPartyClassIcons and autoPvPClassIcons true, with the experiment
enabled. BBP Simple mode has Enemy true in both PvP and PvE saved sets. These
are saved settings, not proof of current live nameplate visibility. No new
Lua error or live nameplate report was supplied.

Requested the default V toggle test while facing a nearby enemy to distinguish
missing live enemy nameplates from a GC class-icon failure. If health bars
appear without GC icons, investigate the basic marker mode, eligibility and
class-data results separately from optional targeting glow. Do not attribute
this to restricted targeting data without evidence. No runtime/install or
third-party changes during diagnosis. No tests rerun because source is unchanged.
The issue remains open pending that live result. No new commit or push.

## November 17 — 0.11.22 NPC aggro display above the plate

Tony requests the NPC display above the plate because cast bars occupy the area
below. The aggro bar is now three UI pixels above the visible name region, with
the text grouped two pixels above the thin bar. Without an accessible visible
name, the display reserves 18 pixels above the health bar for name/level. The
outer plate remains the last fallback. NPC cast-bar appearance no longer moves
the display. Player range labels retain their below-plate/cast-bar layout so
overhead class icons remain clear. The obsolete below-NPC/cast repositioning is
removed. Existing settings and other addon frames are untouched.

Changed in this follow-up are ThreatAwareness.lua, GroupCompass.toc,
tests/threat_awareness_test.lua, tests/classic_test.lua, README.md,
docs/THREAT_AWARENESS.md, docs/TESTING.md, this status file, and the project-memory
start/actions files. Prior work is preserved. Native placement/name/level and
casting checks are open. No new commit, push, or Drive mirror write.

Passed `python scripts/run_tests.py` (21 suites and no-module startup replay),
Lua 5.1 loadfile compilation of 42 source/test files, `python scripts/build_zip.py`
(structure, ZIP integrity and source match), and `git diff --check`. All 33
installed Forever GC files match 0.11.22 after verifying the prior 0.11.21 install.
Reload to verify name/level clearance, a selected NPC's target marker, casting,
and unchanged player badges. Visual placement still requires native confirmation.

## November 17 — 0.11.21 compact aggro bar spacing

Tony's Dire Condor screenshot shows a live NPC distance bracket and aggro
estimate, confirming one native NPC rendering case after enabling nameplates.
The excessive vertical gap came from anchoring to the padded outer nameplate.
ThreatAwareness now anchors three UI pixels below the health bar, or below a
visible cast bar while casting. The text begins two pixels below the thin bar.
Missing/forbidden/secret health bars fall back to the outer plate. Health-bar
replacement and cast visibility changes re-anchor the existing view.

Changed in this follow-up are ThreatAwareness.lua, GroupCompass.toc,
tests/threat_awareness_test.lua, tests/classic_test.lua, README.md,
docs/THREAT_AWARENESS.md, docs/TESTING.md, this status file, and the project-memory
start/actions files. Earlier outstanding work is preserved. No other addon or
saved setting is modified. Tests cover tight spacing, original health-bar
preservation, replacement/fallback, and avoiding visible cast bars. Native
spacing/casting checks remain open. No new commit or push.

Verification passed with `python scripts/run_tests.py` (21 suites and the
no-module startup replay), Lua 5.1 loadfile compilation of 42 source/test files,
`python scripts/build_zip.py` (including structure and ZIP/source validation),
and `git diff --check`. All 33 installed Forever GC files match the 0.11.21 ZIP.
The prior 0.11.20 install matched its archive before replacement. Use `/reload`
to load the changed Lua, then check the compact gap and a casting creature.

## November 17 — missing outdoor aggro display, nameplates prerequisite

Tony reports no aggro estimate or overhead plate on a wild beast. Screenshot
shows the red world name without a plate health bar. Read-only saved-file checks
show GC's experiment, aggro and distances enabled. BetterBlizzPlates has Simple
toggle mode, CVar forcing enabled, and Enemy false in its PvE set. Installed BBP
source resolves outdoor World to PvE in Simple mode. The character's saved
nameplate range is 41 yd. These findings explain a missing plate, subject to
confirmation of current live settings and range. A missing plate prevents GC
from attaching its display. No live module diagnostic was saved yet.

Manual next step is `/bbp` → CVar Control → PvE dropdown → Enemy on, then check a
nearby hostile's overhead health bar. If GC's text/bar is still absent, capture
`/gcthreat status` before changing targets. No runtime, install, other-addon or
SavedVariables writes. Updated the module troubleshooting guide and active
actions only. No code tests rerun because source was unchanged. Native result
remains open, with no new commit or push.

## November 17 — 0.11.20 linked threat settings

The cyan minimap icon's left-click settings now has a common **Threat awareness...**
button on every page. It replaces the buried Other addons entry. The module's
window has **Back to Group Compass**, using Options.Open instead of toggling the
main window closed. Minimap hover help mentions the experiment. With the module
absent, the main window retains its previous size and footer layout.

Tests cover entry from each tab, common-footer ownership, idempotent main-window
opening, and the Back action closing the module window. All 21 Lua suites pass,
including the existing no-module startup replay. All 42 Lua syntax checks,
structure validation, ZIP integrity/source checks, and git diff --check pass.
All 33 installed Forever GroupCompass files match the 0.11.20 archive. The old
installation matched 0.11.19 before replacement. Native visual and click checks
remain open. No other addon was changed. AggroRange/AggroWarning can be disabled
for comparison, but the experiment lacks their warning sounds, calibration and
NPC-specific overrides. Keep the old addon installed until native acceptance.
Implementation remains uncommitted and unpushed. See the module guide for the
complete changed-file list and manual steps.

## November 17 — 0.11.19 removable threat-awareness experiment

Checkpoint `904d057` saved all legitimate 0.11.18 work after diff review,
credential scan, 20 regression suites, and structure validation. No push.

The experiment is isolated in ThreatAwareness.lua, with a separate
GroupCompassThreatDB and optional settings-window handoff. It owns its displays,
polling, events and animation cleanup. `/gcthreat off` disables everything it
adds, persists across reload and leaves the main addon operational. No third-party
addon changes or required dependencies. Range uses public LibRangeCheck when
available, with a guarded native item-probe fallback.

Idle hostile NPC plates show estimated aggro clearance. Hostile units show range
brackets and `YOU` for confirmed targeting. Existing PvP class badges gain a glow
and an optional pulse inside a configurable distance threshold. This is not an
enemy ability-range or private-focus detector. Unknown/restricted inputs remain
unknown. See [settings, limits and removal](THREAT_AWARENESS.md).

All 21 Lua suites, the startup replay without the module, 42 Lua 5.1 syntax
checks, structure validation, and ZIP integrity/source comparison pass. Forever's
33 GroupCompass files match the 0.11.19 archive. The old installed files were
verified against the checkpoint archive before replacement. No other addon or
SavedVariables files were changed. Fully restart Forever to load the new module.
Native
Forever range accuracy, nameplate layout, PvP targeting availability, and saved
disk persistence remain open. New feature changes are not committed or pushed.

## November 16 — 0.11.18 automatic PvP class icons

The class-icon setting now automatically switches to larger red-outlined enemy
badges in battlegrounds, arenas, and while PvP-flagged outdoors. Party badges
return when PvP ends. **Markers → Auto-switch to enemy class icons in PvP**
defaults on. Turning it off keeps party badges in PvP. The existing class-icon
setting turns all class badges on or off. This build removes the 0.11.17 manual
mode and its saved option.

All 20 Lua suites, 40 syntax checks, and ZIP verification passed. The 32
Forever files match the 0.11.18 ZIP. In-game verification of automatic
switching remains open.

## November 16 — 0.11.16 reload shortcut and waypoint example

The minimap icon's right-click menu has a **Reload UI** button beside **Done**.
It calls WoW's built-in reload from the main menu and both submenus. The
**Waypoints & help** window keeps the paste format and example visible above the
field and shows results and errors below it. All 20 Lua suites, 40 syntax checks,
and ZIP validation passed. The Forever install matches the ZIP. Native click
and layout verification are pending.

## November 16 — 0.11.15 pasted TomTom waypoints

**Waypoints & help** accepts a pasted zone, X, Y, and optional description.
**Add Waypoint** and Enter submit through the existing TomTom bridge. Escape
discards the draft and leaves the window open. WoW's map data supplies named
zones. Unknown and ambiguous names leave the list intact and show an inline
message. Coordinates alone use the player's current map.

The same TomTom add flow refreshes the list and compass immediately and keeps
navigation a separate action. The bridge asks TomTom to save new points even
when its default is off. If TomTom returns an existing session-only duplicate,
Group Compass explains how to save the existing point in TomTom.

The prerequisite checkpoint `0a8e988` preserved the 0.11.12–0.11.14 changes.
All 20 Lua suites, 40 Lua syntax checks, and the install ZIP check passed.
The installed TomTom 4.4.1 registry restored a pasted point from its in-memory
saved profile. The native WoW test remains open.
See [Testing](TESTING.md#pasted-tomtom-waypoints-01115--native-forever-verification).

## November 13 — 0.11.14 target marker customization

**Markers → Customize** opens a popup for the targeted mob marker with ten
symbols, eight colors, and a size slider from 10 to 36 px. The preview and the
live nameplate marker use the same style. Settings apply immediately and persist
across reloads. Existing profiles default to the original 15 px cyan diamond.

All 20 Lua suites passed, including live style application, preview, persistence,
and size bounds. In-game appearance still needs verification in Forever.

## November 13 — 0.11.13 personal mob target marker

Group Compass draws a cyan diamond above the accessible enemy nameplate of the
currently targeted attackable NPC. A saved toggle in Markers defaults on. The
marker moves on target changes and clears when the nameplate goes away. It uses
the client nameplate API and needs no position coordinates.

Offline checks cover target switches, nameplate removal and return, protected
plates, friendly and player targets, and toggle persistence. Live appearance in
Forever, including with the player's nameplate addon active, needs verification.

## November 13 — 0.11.12 party map position fallback

Live party bearings try `UnitPosition` first. If either position is unavailable,
Group Compass projects both positions from the same UI map through WoW's map API.
A usable heading and matching projected world IDs are required. The map fallback
uses party tokens. World map pins already query map positions directly.

`/gcompass status` reports native and fallback counts, the first fallback failure,
and the area when available. Each request replaces the character's saved report.
WoW writes it to `SavedVariables/GroupCompass.lua` on reload or logout.

Offline tests cover native priority, usable and unavailable dungeon samples,
different floors, unreadable data, and report capture. Native dungeon verification
is open. Restart Forever, join a teammate on the same dungeon floor, run
`/gcompass status`, and `/reload` to save the report.

## November 13 — 0.11.11 restores access to the TomTom route menu

The TomTom waypoint submenu had the same routing check as the party submenu.
Both lists now open during combat or when Shortest Path is unavailable. A marked
destination row shows why routing is unavailable.

The menu regression reproduced the block before the fix. All 20 Lua suites and
the offline checks against installed TomTom 4.4.1 and Shortest Path 1.35.2 passed.
The ZIP passed verification and all 32 files in the Forever install match source.
Restart Forever and select a nearby saved waypoint to verify the route in game.

## November 13 — 0.11.10 restores party route selection on Forever

Installed Shortest Path Forever v1.35.2 reports API v2. Group Compass 0.11.9
accepted only API v1, which blocked the Party members submenu before it read
WoW's roster. Group Compass now accepts the documented v1 and v2 contracts and
lets players browse the party list even when routing is unavailable. The member
row explains unavailable coordinates, combat, or a provider problem as applicable.

The two regression checks reproduced the failure before the fix. All 20 Lua
suites, structure, and ZIP verification passed. The public API composition check
passed with the installed Forever Shortest Path and ForeverCore, and with the
existing Hardcore API v1 test copy. Game services and journey execution were
simulated. Installed Group Compass 0.11.10 in Forever and verified all 32 files
against source. Native test pending. Restart Forever, right-click the cyan icon,
open Party members, and select a nearby teammate outdoors to check the map route.

## November 5 — Forever icon visible and RestedXP Resume investigated

Tony confirmed the Group Compass minimap icon is now visible. The separate
RestedXP golden path issue remains open. The screenshot shows the pet spellbook.
It does not establish whether the guide step has an active waypoint or whether
Shortest Path has a live route. Saved settings have Journeys and Follow RestedXP
guides enabled. Shortest Path v1.22.31 on Forever passes the existing stock API
and RestedXP integration check. An additional in-memory replay verified that
native Resume clears the route for an arrowless step and restores it with a valid
waypoint. The client and journey execution were simulated in both checks.

The Group Compass guide controls shortcut opens Shortest Path settings. Use the
native Resume guide button under Guidance. The live `/path report` and current
RestedXP step text are needed to distinguish an absent waypoint, a paused or
replaced journey, a planning failure, and a route drawing issue. Runtime and
installation files were left as found during this investigation.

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

## November 4 — 0.11.6 personal group class icons

Requested checkpoint was completed BEFORE feature edits: 71d25c9, pushed to
origin/main. It contains the reviewed 0.11.5 launcher fix; Tony confirmed its
Leatrix tooltip in game. The new 0.11.6 work remains uncommitted for review.

GC now draws a small round Blizzard class icon with a class-colored border
above visible friendly nameplates for party/raid members only, excluding self,
pets, NPCs and unrelated players. Personal display only; no shared raid markers,
nameplate CVars or third-party code/settings are changed. Default ON for new and
existing profiles. Left-click cyan icon > Map markers > Class icons above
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

## November 3 —0.11.5 Leatrix launcher-tooltip compatibility fix

Screenshot's generic custom-button tooltip came from Leatrix Plus replacing our
non-standard minimap button. Register our cyan launcher through the existing
public LibDataBroker/LibDBIcon libraries so Leatrix recognizes it and retains our
three-line tooltip and left/right clicks. No provider code or settings changed.
Leatrix_Plus is now an OPTIONAL load-order dependency so its shared libraries
exist before GC; nothing new must be installed. Standalone custom launcher stays
as the tested fallback when no library supplier is enabled. No copied libraries.

Saved minimapPos migrates from legacy buttonAngle and both fields stay compatible.
Standard-library dragging persists position; ordinary appearance refreshes do not
reposition/unhide collector-managed icons. Reset restores position deliberately.
19 suites, structure/ZIP, actual standard libraries from BOTH TomTom and Leatrix
in BOTH game folders, diff and install checks PASS; native frames/collector filter
are doubled. Installed31 matching source/package files per GC target. Original
4,756 dependency hashes and all26 Leatrix files checked unchanged. No backups or
SavedVariables writes. GC-224 native grouped-hover/reload test pending. Existing
bed6dcb checkpoint untouched; new fix uncommitted. Tony withdrew the RXP-guidance
complaint; no RestedXP behavior/menu wording changed in this task.
Full closeout: docs/LAUNCHER_COMPAT_0.11.5.md.

## November 3 — approved0.11.4 Elsewhere milestone

Tony says the current changes look good and requests check-in. This milestone
contains the Elsewhere row/default-on saved toggle, remote member/waypoint labels,
compact overflow/hover details, clearer navigation actions, Other addons settings/
report tab, launcher left/right/drag help and honest guide-controls label. It
builds on313f893 and includes the0.11.1 through0.11.4 changes documented below.
Historical uncommitted notes below describe the state before this checkpoint.

Rechecked: python scripts/run_tests.py (18 suites), check_structure.py, actual
stock SPF API/RXP composition and TomTom4.4.0 Forever/4.3.13 Hardcore registry
checks PASS; git diff --check PASS. No runtime or installed-addon change in this
check-in. Existing0.11.4 package/install verification remains recorded. No push.
General visual approval does not prove every manual check: GC-221/GC-222 and
GC-220 guide-step/hidden-arrow/Forever acceptance stay open; GC-223 direct Resume
requires upstream public support. Commit message: Milestone: Elsewhere indicators
and navigation help.

## November 3 —0.11.4 guide-controls label clarification

Renamed our shortcut to RestedXP guide controls... to describe its real action:
it opens the native controls, then Guidance > Resume guide is still required.
The actual native Resume button calculates the golden route to the current RXP
destination, without restarting guide/quest progress. Checked stock API, slash
parser, settings initializer and tracker menu: no public Resume, named button or
stable /click target. Do not scrape private callbacks/widgets or modify providers.
Faster native path: right-click SPF journey tracker heading > Resume RestedXP guide.
GC-223: direct GC Resume requires an upstream public action; unavailable currently.

Installed0.11.4 in both exact GC folders;31 matching source/package files each.
All18 suites, structure/ZIP/diff pass;4,756 third-party hashes unchanged. No
backups/SavedVariables/provider writes or new commit. Includes0.11.3 launcher
three-line hover help. Native visual checks GC-222/GC-221/GC-220 remain open.

## November 3 —0.11.3 launcher hover help installed

Minimap launcher now has three separate wrapped tooltip rows: left-click opens
compass/map/other-addon options; right-click opens navigation choices for guide
controls, members and TomTom points; left-drag moves the icon. Click behavior is
unchanged. Installed31 source/package-matching files into both GC folders, no
backups/SavedVariables/provider writes;4,756 third-party hashes still unchanged.
18 suites, actual launcher three-line/leave check, structure/ZIP and diff checks
PASS. Native tooltip appearance remains part of GC-222. No new commit after313f893.

Clarification requested by Tony: the ACTUAL native Resume guide button plans the
golden path to RXP's current navigation destination (NPC/objective/travel step);
it does not restart the guide or alter quest progress. Our Resume... menu item
ONLY opens those controls. Stock API/CLI provides no direct Resume action, so
Guidance > Resume guide still requires a native click; no one-click promise.
This distinction is easy to misread and remains a native UX limitation.
Closeout supplement: docs/MENU_HELP_0.11.2.md (0.11.3 section).

## November 3 — 0.11.2 clearer target menu and settings/help

Installed0.11.2 in Hardcore and Forever's exact GroupCompass folders;31 files
match each source/package. Third-party4,756-file comparison still unchanged.
18 Lua5.1 suites, structure, actual stock SPF API/RXP composition, ZIP and diff
checks PASS. No provider changes, private calls, SavedVariables or backups.

Right-click menu now has Resume RestedXP guide..., Party members and TomTom points;
Selected Blizzard quest appears only when this client can provide it. Hover help
uses a title plus wrapped explanation on each actionable row. Recalculate this
route and Stop this route appear only for our applicable owned route; settings
and reports moved to cyan left-click > Other addons (or /gcompass options).
This tab has native SPF, RXP and TomTom settings plus Route report (diagnostics),
all with hover help. Menu height shrinks with the number of actions.

IMPORTANT: Resume is a native-controls shortcut, not a one-click resume. Stock
SPF exposes no public Resume API or slash action. It opens /path; choose Guidance
> RestedXP guide > Resume guide, bottom red button. Tooltip and chat say this.
No namespace/widget scraping or support patch was added. Recalculate resends the
same target/member snapshot; reselect a member for a fresh location. Stop cancels
only our route, not a separate guide, saved point or TomTom arrow. Report is
troubleshooting output and does not change a target or send anything automatically.

GC-222 OPEN: native hover wrapping, conditional rows, tab links, compact sizing
and Resume handoff. GC-221 Elsewhere visual/toggle and GC-220 guide advancement/
hidden arrows remain open. Unmodified Forever gameplay acceptance pending.
Pre-existing0.11.1 changes retained;0.11.2 work remains uncommitted after checkpoint
313f893. Detailed commands/files/manual checks: docs/MENU_HELP_0.11.2.md.

## November 3 — 0.11.1 Elsewhere line installed

Confirmed clean checkpoint 313f893 before feature edits (local commit; no push).
Installed 0.11.1 in both exact GroupCompass folders: 31 matching files each.
No backups, SavedVariables or third-party addon writes; 4,756 dependency files
matched pre-install hashes. New feature remains uncommitted after that checkpoint.

Elsewhere is a compact line beneath the original compass, visible alongside local
markers. Remote member names use available continent labels; remote TomTom points
use their map/area names. Missing names fall back to Different world area only
when a separate world/continent is established. Unknown/offline locations are not
misrepresented as remote. No invented bearing/distance or extra map pins.
Compass options > Show Elsewhere line (remote members and points) defaults ON,
applies immediately and saves OFF across reload; Reset defaults restores ON.
Empty lists/demo hide the row. Crowded rows summarize and hover lists up to 20
remote identities, with an explicit remaining count. Local bearings retain their
positions; the extra row adds text-size + 7 UI pixels only when visible.

18 regression suites, structure, actual stock SPF API/RXP composition, actual
Forever TomTom4.4.0 and Hardcore4.3.13 registry checks, ZIP integrity/source match
and diff check PASS. TomTom4.4.0 moved its public registry to core/waypoints.lua;
test harness now covers that audited layout; no GC bridge/runtime provider change
was required. WoW frames/projection/callback services are doubled in offline tests.

GC-221 OPEN: native visual placement, local+remote members/waypoints, hover/overflow,
checkbox OFF/reload persistence, re-entry/deletion clearing; unmodified Forever
acceptance stays open. Reload and confirm0.11.1; options are cyan left-click >
Compass (or /gcompass options). RXP after reload still needs /path > Guidance >
RestedXP guide > Resume guide: its public API has no current-destination getter.
Tony confirms toggling guide following refreshed [RXP]; do not claim automatic
reload recovery. Full closeout: docs/ELSEWHERE_0.11.1.md.

## November 3 — RXP marker visible; second TomTom point is cross-continent

Tony confirms the RestedXP marker did show up after enabling native guide
following/resuming. Settings screenshot shows both Follow RestedXP guides and
Follow TomTom's arrow enabled. This confirms one visible RXP marker, not yet
step advancement, reload recovery, hidden-arrow behavior or Forever acceptance.

Live `/gcompass waypoint list` screenshot identifies T1 DistinctltyName on
map1457 (Darnassus), 76.2,57.8, and T2 TomTom waypoint on map1453 (Stormwind),
57.9,41.3. The player is in Darnassus. T2 is on the other continent, so the
existing same-world compass filter explains its absence; no lost waypoint or
label-collision defect is established. Add a second local point and face it to
check simultaneous local markers. No code, settings, SavedVariables, install or
Git mutation is needed for these two findings. Native arbitrary SPF routes/turns
remain outside the public API; GC-220 stays open for the remaining checks.
Documentation-only update: no runtime tests rerun. Reviewed the inserted notes
and ran git diff --check; previous 18-suite pass is unchanged, not a new result.

## November 3 — missing unified markers reported; client check remains open

Tony reports two TomTom points in the menu but one label on the strip, a visible
RestedXP Step 22 arrow without an RXP strip marker, and a rendered native Shortest
Path journey without a strip marker. Screenshot places player in Darnassus while
viewing Stormwind; it does not establish the second point's live coordinates.

Code review confirms: TomTom markers require the same world and front-facing
bearing; overlapping labels retain ticks/hover but hide a name. RXP observation
requires SPF's native Follow RestedXP guides and a fresh Resume guide/step request.
Saved settings have restedxp=false, but the file may lag the current session.
The menu's separate-journey message is consistent with a native/manual route;
stock API v1 has no getter for that route's destination or next turn. Version
0.11.0 cannot display every rendered SPF journey. Earlier coverage was overstated;
do not mark GC-220 accepted or add private provider/frame reads to hide this limit.

Both installed GC folders match current source by SHA-256. Re-ran
`python scripts/run_tests.py`: all 18 suites PASS. These offline checks do not
reproduce the screenshot's live state. Requested `/gcompass status` output to
confirm loaded version and destination status; reply pending. No runtime,
installed addon, settings, SavedVariables or Git state changes in this diagnosis.
Native acceptance, second-point visibility reason and guide setup remain open.

## November3 —0.11.0 unified destination bar implemented

Installed0.11.0 into both exact GroupCompass folders (Hardcore and Forever); all31
files match package/source hashes. Other addons/settings untouched; no backups.

TomTom points remain; GC menu destinations now show[Route], selected TomTom points
merge into one label, and stock SPF's RXP public requests show[RXP] with step/title
updates. No private frame/state reads or provider modifications. RXP requires
SPF Follow RestedXP guides + Resume guide after reload. This is final destination
bearing only; native Alt-click journeys/next bends/cross-world targets remain
unavailable through the stock API.18 suites and actual Forever/HC API+RXP adapter
composition pass. No new commit after milestone9cfb3e1. Native label/hidden-arrow
checks and unmodified Forever acceptance remain open. See UNIFIED_COMPASS_0.11.0.md.

## November 3 — milestone checkpoint and arrow roles

Tony authorized a milestone commit of current Group Compass work. Documented
arrow ownership in docs/NAVIGATION_GUIDE.md: our horizontal compass, RXP blue
Step arrow, TomTom gold name/yards/stars arrow, and SPF travel route/turn guidance.
Member selection changes the SPF request only; other arrows retain their own
targets. Cyan map line means boat travel. No new runtime behavior or third-party
changes in this checkpoint. All17 suites, structure, actual Forever API/TomTom
checks and both stock-engine switching replays pass. Fresh TomTom/member native
Hardcore controls are user-confirmed; repeated A/B/A and native Forever tests
remain open. Milestone is a local Git commit; no push requested.

## November 3 — fresh TomTom point through GC menu PASSED

Tony confirms the suggested fresh road waypoint works when selected through GC.
Record HC-013 / GC-035 as a native single-waypoint selection pass. No new report,
coordinates or stroke counts supplied; do not invent them. Member selection was
also user-confirmed working earlier. The old saved point fails via the native
provider command too, so that specific case is not a GC menu handoff defect.
No runtime/provider/install changes were needed. General repeated A/B/A routes,
precise cause of the old point's refusal, and unmodified Forever acceptance are
separate remaining checks. GC0.10.2 is still not installed in Forever. No new
runtime tests run for this documentation-only acceptance update.

## November 3 — same saved point also fails without GC; cyan means boat

Read working capture as text: rev584, map1457(Darnassus),12 measured/drawn walk
points,13mini/16world strokes. Playerworld1(9948.900390625,2091.60009765625),
goal(10082.162109375,2041.90234375). Both start and goal differ from failed GC
TomTom case; goals are about1604yd apart. Snapshot has no owner field.
Tony confirms member selection through GC menu works. Screenshot's cyan curve
is stock SPF's boat-leg color, not member class color; GC sends coordinates/name
only. Gold walking, green flight. No color, runtime or installed-addon edits.

Exact-point control: Tony ran `/path way #1414 44.800972673 8.387378696 Exact
saved point` (the stored TomTom UID, bypassing GC) and confirms NO route appears.
This case is therefore not menu-specific: the provider cannot currently plan
to that saved destination. Combined with stock-engine replay, do not patch GC
or a provider to hide the refusal. This is not proof of physical inaccessibility
or the precise terrain defect. Suggest a fresh uniquely named TomTom point on
a known road where map-click navigation works, then select it in GC's menu.
No user waypoint was deleted or changed. GC-218's exact saved-point case is
explained; general native repeated TomTom selections and unmodified Forever
acceptance remain open. Evidence: working-click-comparison-2026-11-03.json.

## November 3 — stock Forever audit and menu/click discrepancy

Forever is the primary acceptance target; all third-party addons must remain
unmodified. AGENTS.md and R06/R18 now enforce this. Audited24 addon folders:
SPFv1.22.18, TomTomv4.3.13, OpenMapv0.7.5-beta/API4, RXPv4.11.29. GC0.10.2
is not installed in Forever yet; its30-file ZIP matches source. Private hc-test.9
still uses v1.22.9 (24 upstream files changed,2 added); it is NOT a current full
simulation and was not partially upgraded. No runtime or installed-addon changes.

17 GC suites, stock API/TomTom checks, structure and7 private suites pass.
New scripts/check_spf_journeys.py loads actual stock API/GC/Nav/Planner/Search/
Walks without HC modules: five alternating selections pass on both v1.22.9 and
v1.22.18. Exact saved failed world goal has no plan; valid goal recovers.
Projection/driver/time are doubled, so this is not native Forever acceptance.

Tony confirms direct long control rendered9 points/14mini/8world strokes,103s.
Later GC menu request: ownerGroupCompass, guidedoff, settled2rounds/no plan,
paths0. Saved goal world1(10742.2080078125,579.92578125); player
(10335.7001953125,820.7000122070312). TomTom UID is map1414 fractions
(0.4480097267300475,0.08387378695540161), not report's rounded map1438 location.
Tony subsequently says Alt+left-click works where our UI does not. Do not close
GC-218: working-click /path report + /reload capture requested to compare exact
destinations. Native GC known-reachable point test also pending. Stock SPF's
OpenMap conversion remains a separate unverified launch concern. Full versions,
checks, boundaries and next steps: docs/FOREVER_LAUNCH_CHECKLIST.md and
CLOSEOUT_2026-11-03_FOREVER_AUDIT.md. Hardcore control passed; all rendering and
menu/client acceptance are NOT declared complete.

## 2026-11-02 — direct provider route exists; short-path drawing unresolved

Additional check after Tony said continue: using the exact reported player and
zone-bounds approximation of58.6,44.8 gives32.081yd; actual world-map Strokes.Map
with1002x668canvas,10px goal andzoom0.2/0.5/1/2 yields0 strokes at every zoom;
minimap0. Approximate projection is NOT the exact saved endpoint/view.
A longer control, map1438 55.9,57.8, routes from reported player through actual
Nav1/Path in9 points,722.915yd. Actual stroke generation gives6world/12minimap
strokes in tested views with goal gaps enabled. No character movement required:
first close /path report and /reload to save; then /path way #1438 55.9 57.8 Long
path test. Stay still, wait15s, check both maps and /path report if absent.
No native success or code fix claimed; original gate remains OPEN.

Tony ran `/path way #1438 58.6 44.8 Path test` directly. New native report:
player Teldrassil 58.9,44.0; Journey Path test, owner player, guided on;
search settled in one round; walk4s, measured=true, two drawable points;
revision2; minimap visible/alpha1/radius233.333 with0 strokes; world1438
visible/stitched, one route pin and0 strokes; no caught errors. First point
matches player world1(10337.700195312,813.40002441406). Route creation and
geometry now confirmed; this differs from the earlier no-journey/rev0 report
and the separate exact destination that the engine refused.

Current destination is close. A read-only replay of actual FlightLines/Strokes
with a synthetic28yd segment,140px minimap,1.53 scale,233.333yd radius and8px
goal radius yields0 strokes because all breadcrumbs fall inside the stop gap.
The same fixture at179yd yields8 strokes. This establishes normal short-route
suppression, NOT the exact cause of Tony's report: its endpoint/zoom/frame
values are not yet saved. Earlier farther-away failure remains unverified.

GC-218 / HC-011 OPEN: asked Tony to close report, /reload once and reply saved.
Read the latest character capture as text; replay exact path endpoints and map
view before editing. Disk still held older paths0/revision0 capture when checked.
If exact short route is entirely covered, test a farther routable destination
without walking before reporting; do not invent a straight-line fallback.
No runtime edit, install, public API, Group Compass or Forever change in this
checkpoint. Seven private suites and git diff --check pass; native visibility
is NOT declared fixed. See private SHORT_ROUTE_CLOSEOUT_2026-11-02.md.

## 2026-11-02 — native capture received; exact destination rejected by engine

hc-test.9 capture: paths0, no walking leg, minimap visible/alpha1/radius233.33,
zero strokes; world map closed at capture. Player world1 (10435.6005859375,
958.6000366210938), goal (10742.2080078125,579.92578125). Only initial route event;
capture4.041s after request. Search status was not stored, so the capture alone
cannot distinguish still calculating from settled failure. It rules out minimap
opacity as the reason for zero lines in that sample.

Replayed EXACT captured world positions through the real unchanged Path and
JourneySearch/Walks/Nav. Direct result: unreachable. Full journey settles with
no plan, pending0, one round. Controls from the SAME player position succeed:
Shadowglen anchor4 points/186.15yd; Dolanaar11 points/897.80yd; 25/50/75% toward the
failed target also succeed. Suggested TomTom point58.6,44.8 projects approximately
to the tested nearby anchor and produces4 points in the zone-bounds fixture.
This is a recorded-engine reachability refusal, not proof the place cannot be
walked to in the real game; the precise data/geometry reason remains unverified.

Installed Foreverv1.22.14 has byte-identical Path.lua, PathGrid.lua and all14
Kalimdor navigation chunks. No runtime file, data, GC or Forever change made in
this diagnosis. hc-test.9 remains installed. Seven private suites and expanded
actual-engine replay pass. No invented straight-line fallback or terrain edits.

Native control requested: while in Teldrassil, /tway 58.6 44.8 Path test, then
GC cyan right-click > TomTom waypoints > Path test; wait15s without moving. If this draws, the
original destination's rejection explains the missing path. If not, take another
/path report and /reload capture for the valid control; another issue remains.
GC-218/HC-011 remains OPEN until that distinction is observed. Evidence JSON,
raw local SV copy and engine output live in the private workspace. Use the
CAPTURE_ANALYSIS_CLOSEOUT_2026-11-02.md inventory/commands for handoff.

## 2026-11-02 — hc-test.9 rendering diagnostics; both-map failure remains open

Tony confirms the golden path is absent on BOTH maps in Hardcore after hc-test.8.
Installed source/manifest still match the private test copy. Saved options have
journeys/mapRoutes on, RestedXP/TomTom-arrow follow off. Existing FrameXML.log only
has an old unrelated addon-load error; no persisted render capture existed.
/path debug traces rides; the old /path report lacks paint/geometry visibility.
The prior projection repair did not resolve the reported symptom.

hc-test.9 adds private diagnostics to existing /path report: source point count,
walk measurement/error, minimap/world stroke count, visibility/alpha, map/radius,
player/path coordinates. It saves a detached snapshot to the existing character
SavedVariables field ShortestPathForeverCharDB.hardcoreRenderCapture, including
frame levels, first stroke geometry/alpha/width, paint revision/time and the last
16 route updates. WoW flushes this on /reload/logout; no SavedVariables file was
edited by Codex. No Group Compass or public-provider API change, no engine/terrain
change, no extra support extension, no Forever writes or provider distribution.

Capture steps: /reload to load hc-test.9, reproduce the missing path, leave the
main map open, run /path report, close the report and /reload again. Tell Codex
when done; it can read the character's saved file directly, so pasting is optional.
Only the last requested report capture is retained; normal gameplay does not
continuously write snapshots. Existing preferences/waypoints/progress are retained.

Seven private suites pass, including actual Route/Core Report composition with
both-map painters, empty geometry without errors, detached bounded captures,
false/secret values, stale-stroke clearing and report size. Existing real terrain
and repeated/moved searches still pass. All116 installed source hashes match;
18 reviewed upstream differences plus one Compat module, 115 originals unchanged.
Two pre-existing inactive installed support files remain unreferenced.
GC-218 / HC-010 remains OPEN: awaiting a native failed-state capture, not a claimed
routing fix. Group Compass remains0.10.2. See DIAGNOSTICS_CLOSEOUT_2026-11-02.md
in the private workspace for exact files, commands and remaining checks.

## Current hc-test.8 — stitched-map projection repair

Tony supplied a native hc-test.7 report: build 70576, level-4 NightElf Rogue,
Teldrassil 56.0,41.0 to 63.6,35.6; owner player, guided on, settled one-walk plan
66s, no caught errors, RXP following off. This is a player-selected provider route,
not a GC-owned API route. The previous nearby offmesh fixture is not its cause.

Rounded-coordinate replay with bundled zone bounds finds five terrain points,
469.18 yards / 67.03s. Rounding/projection is approximate; native report says66s.
Found a concrete independent bug: UI/OpenMap.lua projected continent/world yards
through C_Map.GetWorldPosFromMapPos, which expects UI-map fractions. OpenMap's
public CanvasFromWorldPos already takes continent/world yards. That unnecessary
conversion can silently return nil or wrongly place lines on the stitched map.
The new regression fails before repair; now passes using the actual installed
OpenMap v1.2.1 API plus Route.lua's resolver and both-map stroke generators.

hc-test.8 passes the existing world point directly to OpenMap's public API.
This is a separate provider/OpenMap bug fix, not an interface added for GC.
GC 0.10.2 stays stock-API-only. Six private suites, real terrain/repeated-journey
checks and 116 installed source hashes pass. The 17th reviewed changed upstream
file is UI/OpenMap.lua; terrain/Planner/API/RXP/TomTom remain unchanged.

The same faulty adapter exists in the read-only installed Forever v1.22.14.
It was NOT modified. GC's API compatibility is verified offline, but an unmodified
Forever + OpenMap rendering pass remains a launch gate; we cannot promise an
upstream drawing bug is absent. No message/issue/PR sent to its maintainer.

Native GC-218 / HC-009 stays OPEN until Tony reloads/reopens maps and repeats
point A, moved start, point B, return to A. If world lines return but minimap
still fails, capture that distinction; this fix only changes world-map projection.
Two inert installed support modules remain unreferenced; prior deletion block
GC-219 is unchanged. No backups, SavedVariables or live Forever writes.

## Stock API correction — 0.10.2, first installed with hc-test.7

Tony clarified that Group Compass must work with the unmodified Forever addon.
The 0.10.0 source menu depended on custom provider methods and violated that
boundary. They were not upstream APIs. That implementation is superseded.

Group Compass now calls only upstream API v1 Navigate, CurrentStop, Active,
Cancel and optional Ended. No private namespace/DB, injected methods, source
setting writes or engine code is used. TomTom/member selection sends coordinates;
members are snapshots. Retry resubmits our owned destination; Stop cancels only
GroupCompass-owned routes. Shortest Path's automatic followers stay as configured.
RestedXP opens native settings: Guidance > Follow RestedXP guides, then RestedXP
guide > Resume guide. Native arrow/compass supplies turns; our bar still shows
member and TomTom destination bearings. No next-turn getter exists in stock API.

Blizzard tracked quest means the quest selected in Blizzard's tracker, whose
exposed destination can be submitted when available. That lookup is unavailable
on the tested Hardcore client; TomTom and RestedXP routing are separate features.
API acceptance/Active is not proof that walking geometry was found. Route report
opens the provider's existing /path report; our status does not invent progress.

Removed both private app-support modules and their TOC entries from source.
Private hc-test.7 retains only Hardcore compatibility changes. The current
unmodified Forever v1.22.14 install was read only. Composition passes with its
unchanged Core/API.lua and the pinned original v1.22.9 API. Seventeen GC suites,
five private suites, actual TomTom composition, structure/ZIP and real terrain
checks pass. Real Search/Walks/Nav tests pass after moving start, switching goals,
returning to an existing goal, repeating it and warm replanning.

Installed GC 0.10.2: all 30 filenames/hashes match. Installed private hc-test.7:
all 116 source files match; two obsolete files remain on disk because automatic
approval review blocked deletion without a specific reason. The TOC references
neither file, so neither loads after restart. No backups or SavedVariables edits.

GC-218 remains OPEN: Tony reports no Lua error and a path that works once but
sometimes fails after moving and selecting another/existing point. Offline tests
do not reproduce that exact failure; an approximate offmesh fixture is not its
proven cause. The native hc-test.7 report has since been received; the hc-test.8 projection
repair above requires native retest.
Full client restart, then right-click cyan icon > TomTom waypoints > select a
nearby point, move, select another and return to the first. No second map click
is needed. GC-217/HC-008 native review and Forever launch acceptance remain open.
See docs/CLOSEOUT_2026-10-30_STOCK_API.md for file inventory and commands.

Historical checkpoints below retain the facts and limitations recorded at the time. Earlier private getter/source-menu instructions are superseded by this correction.

Date: 2026-10-30.

## Latest checkpoint: golden-path targets 0.10.0 / hc-test.6, 2026-10-30

Right-click launcher selects RXP, named TomTom points or a member's current
location snapshot; left-click retains options. Menu exposes target/search/failure
state, Retry, Stop and unavailable native quest reasons. Group Compass only calls
optional provider APIs; all compatibility/settings control remains in the separate
private provider. Source selection is an explicit replacement. Manual targets
disable RXP/TomTom automatic followers; selecting RXP resumes native progression.

18 consumer and seven provider suites pass, including actual RXP/selector/consumer
composition. Three real terrain searches and both-map geometry pass; approximate
points near the pictured area return offmesh. This is a possible lone-dot cause,
not confirmation of the exact live failure. GC-217/HC-008 and GC-218 stay open.
Original release hashes were re-pinned locally after Forever independently
updated to v1.22.14; all 115 original v1.22.9 hashes match the published release.
See docs/CLOSEOUT_2026-10-30_ROUTE_TARGETS.md. Full restart for new TOC modules.

## Latest checkpoint: first party-pin lifecycle fix 0.9.4, 2026-10-29

Tony's nil fill at MarkerStyle.lua:13 is reproduced by the real documented pool
order: OnReleased precedes OnLoad on first acquisition. Cleanup now tolerates
the expected pre-artwork state. The old test skipped this reset and missed the
failure. A map exception could abort Core before drawing the friend's name.

All 17 Lua 5.1 suites, actual installed TomTom API and structure/ZIP checks pass.
New coverage includes repeated party joins/leaves, new/reused pins, map switching
and actual Core/Maps composition. Source/package/install are 0.9.4; all 29
installed hashes and file names match. Automatic approval blocked directory
clearing; in-place copying succeeded without backups or extra files. Native
party/OpenMapClassic behavior remains GC-216; no full-client pass is claimed.
No changes to OpenMapClassic, Shortest Path, Forever or SavedVariables. Details:
docs/CLOSEOUT_2026-10-29_PARTY_PIN.md.

## Latest checkpoint: route-source clarity 0.9.3, 2026-10-27

Zero TomTom points can coexist with a separate Shortest Path journey. Screenshot
confirms foreign-journey status, not its owner. RestedXP is likely from source/
defaults, but not natively confirmed. Owned waypoint-deletion cancellation passes.
0.9.3 identifies RestedXP/TomTom through the public owner query, explains separate
journeys and adds Route settings in the waypoint window. No provider preferences
changed or foreign journeys cancelled. Native source/clearing review is GC-215.

17 suites, actual TomTom API, five private provider consumer suites, package and
29 installed hashes pass. Three changed runtime files installed; no provider,
Forever, SavedVariables or Git mutations. Full file/check/manual details:
docs/CLOSEOUT_2026-10-27_ROUTE_SOURCE.md.

## Latest checkpoint: hc-test.5 XML map artwork, 2026-10-27

Tony confirms native gold path rendering on both maps. Map.xml:10 still warned
about missing UI-QuestPoi-OuterGlow, repeated 19 times. Hidden atlas attributes
are resolved by XML before Lua guards. All six are removed from the separate
provider template; dock/flight callbacks use checked native art or existing
Classic ring/goal fallbacks. Goal-stop artwork remains checked on acquisition.

Five private suites pass, including reproduction before the fix, actual pin
callbacks and repeated missing/native art profiles. Syntax/XML/TOC, unchanged
original source and 117 installed SHA-256 checks pass. Five private runtime files
updated; Group Compass 0.9.2 runtime, Forever and SavedVariables unchanged.
/reload and close/reopen the main map; native warning-free lifecycle remains
HC-007 / GC-113. Full movement/turn/transport/launch acceptance remains open.
Private file/check/manual details: shortest-path-hardcore-test/XML_ART_CLOSEOUT_2026-10-27.md.

## Latest checkpoint: compass appearance controls 0.9.2, 2026-10-27

Added Compass (default) and Map markers tabs without enlarging the options window.
Compass sliders adjust width (320–1200), height (40–160), and all bar text (8–20),
with current values, limits and live saved preview. Height also enforces a minimum
of 3 * text size + 16 to prevent overlapping rows. Defaults stay 620/46/10.
Geometry, N/E/S/W/member bearings, collision widths and hover resize together;
hidden bars stay hidden. Existing map controls and global reset remain available.

All 17 suites, actual installed TomTom API composition, structure/ZIP/source,
29 installed SHA-256 comparisons and the four private-provider consumer suites
pass. Five changed addon files installed without backups; no provider runtime or
Git changes. Native interaction/layout/persistence review is GC-214. Details and
exact file/check list: docs/CLOSEOUT_2026-10-27_COMPASS_APPEARANCE.md.

## Latest checkpoint: 0.9.1 headings and hc-test.4 map artwork, 2026-10-27

Tony confirmed golden path rendering on the minimap. Opening the world map then
failed because StopPin dereferenced a missing Forever-only waypoint atlas. The
separate hc-test.4 provider now uses its existing gold dot when goal/ring/button
art is absent, with readable font numbers for fallback stops. Native art remains
unchanged when available. Four private regression suites and three terrain/map
geometry checks pass; all 117 installed files match source. Reopen-map verification
is HC-006; sustained RXP/turns/movement/transports and Forever remain open.

Group Compass 0.9.1 adds N/E/S/W without increasing the 46-unit strip. Labels
follow the same angular convention as members, work solo and without coordinates,
and clear with unavailable facing. All 17 suites, actual TomTom API composition,
structure/ZIP/source checks and 29 installed hashes pass. Visual gate GC-213.

Automatic approval review rejected directory clearing; changed-file copies into
both exact addon folders succeeded with complete hash/file-set verification, no
backups or SavedVariables edits. No Git mutations. Detailed files, commands,
limitations and retest: docs/CLOSEOUT_2026-10-27_CARDINALS_AND_MAP_ART.md.

## Latest checkpoint: private hc-test.3 hazard/planner watchdog fix, 2026-10-27

Tony's native timeout at 13:13:12 goes RXP.UpdateGotoSteps > JourneySearch.Start >
Planner.Plan/BakedCost > Hazards.Segment/Clip. Initial graph preview was synchronous
and had no active deadline. Reused-batch proof and timer planning could also enter
directly. The new private search_budget_test.lua reproduces synchronous excessive
map reads before the fix using actual data/graph/hazards/search/scheduler.

Provider-only runtime changes: PathJobs.lua adds cancellable deferred work using
its existing notification queue; JourneySearch.lua queues preview/reuse/timer
planning with revision guards; Hazards.lua yields between zone checks; TOC is
hc-test.3. Core path/Planner/Nav/Strokes and avoidance rules are preserved.
Timer jobs coalesce, work is FIFO, path callbacks retain priority, unexpected
errors remain visible. No Group Compass runtime, RXP source or Forever edit.

Checks: private verify.py passes three suites, source hashes, syntax/TOC/XML,
unchanged consumer composition, stale-work cancellation, replacement, combat,
warm/timer cache rebuild, scheduling order, error delivery and original penalty
equivalence. Fixture max slice 2.902 ms over 452 aggregate slices uses simulated
map API cost, not native timing. check_engine.py passes three cold asynchronous
terrain jobs with identical synchronous costs plus both-map strokes and the
historical limited cross-world plan. Four private files installed; all 117 hashes
match. Native RXP/manual routes and responsiveness remain HC-005/GC-109; /reload
and retest. Detailed inventory/checks: private TIMEOUT_FIX_CLOSEOUT_2026-10-27.md.

## Latest checkpoint: private provider hc-test.2 startup event fix

Tony's first native load failed with unknown SUPER_TRACKING_CHANGED in both
journey and flight-pin startup. Journey initialization stopped before attaching
its event handler/final Hide. The adjacent USER_WAYPOINT_UPDATED registration was
also incompatible. The existing test double accepted every event and missed this.
New private tests/events_test.lua reproduces the exact fault using both actual
initializers, then verifies unsupported/supported/no-query profiles after the fix.

Private Classic/Compat.lua now registers optional navigation events only when
supported; Journey/Journey.lua and UI/FlightPins.lua use it at three call sites.
TOC version is v1.22.9-hc-test.2. Normal required events and unexpected errors are
not suppressed. Private tools/verify.py passes both suites including unchanged
Group Compass consumer composition and original Forever SHA checks. Four deployed
runtime files changed; all 117 installed hashes match. No Group Compass runtime,
Forever or SavedVariables file changed; prior documentation edits are preserved.
Detailed files/checks: private EVENT_FIX_CLOSEOUT.md. /reload and Navigate to the
nearby point; native route visibility/movement remain pending. No Git mutation.

## Latest checkpoint: separate private SPF Hardcore test copy, 2026-10-26

Tony explicitly selected a separate, undistributed provider test for pre-launch
testing. Workspace: C:\Users\Gaming PC\Documents\git\Wow_Addons\shortest-path-hardcore-test.
Based on installed SPF v1.22.9, version v1.22.9-hc-test.1/interface 11509. It is
installed into Hardcore AddOns\ShortestPathForever; all 117 source/installed file
SHA-256 values match. Group Compass remains 0.9.0. No GroupCompass/ runtime file,
original Forever source, other addon or SavedVariables was modified.

Provider-only work: nine original files changed, two Classic modules added. The
full upstream engine/nav/route geometry remains unchanged and SHA-pinned. Native
waypoint capability guards choose its existing fallback arrow; added private
read-only GetGuidance and local minimap/map opening/item cooldown/flight tracking
guards. Initial duplicate compass/TomTom-follow/sharing/release popup disabled;
bend progression enabled. Licence/attribution retained. No Git init/commit/push.

Checks: private tools/verify.py passes Lua 5.1 syntax for all source, XML/TOC paths,
upstream immutability and real Guide/Arrow/API regression plus unchanged Group
Compass consumer composition. tools/check_engine.py passes three real walking
paths and world/minimap geometry (9/23/17 points, 182/139/151 world strokes,
8/9/8 minimap strokes), missing terrain and an estimated cross-continent plan.
UI/client services and map projection are doubled; encoding uses Python adapters.
Native loading, placement, movement/arrival/combat, transports and Forever launch
verification remain open. Private README.md/STATUS.md/install-report.json,
upstream-manifest.json, compatibility.patch, tools and tests record the exact work.

This checkout changes only these notes, active tracker/design and Drive manifest;
the separate test source is not added to the Group Compass repository or package.

## Latest checkpoint: local check-in of 0.9.0, 2026-10-26

Tony reports that things look good and explicitly authorized this local check-in.
Includes all accumulated addon, original artwork, regression tests, routing API
research/prototype and project notes since 02e0bbe. Generated ZIPs/logs and local
.test-tools remain ignored. No runtime behavior or installed file changed in this
check-in task. Only this checkpoint, progress note and feedback item were edited.

Checks repeated: python scripts/run_tests.py PASS all 17 Lua 5.1 suites;
python scripts/check_structure.py PASS; git diff --check PASS. Inspected current
status, tracked diff and every untracked candidate; no credential-pattern matches
in source/test/docs/scripts/integrations. Git staging review/check precedes commit.
Use git log for the resulting commit ID. This request authorizes a local commit;
no remote push was requested. The detailed file list and implementation checks
remain in the previous checkpoint below.

Tony's feedback is broad, not a claim that every native acceptance scenario ran.
GC-212 remains open for the detailed in-game matrix; SPF Hardcore compatibility
and actual next-turn/golden routes remain separate GC-105/106/210. Next priority:
record specific native checks as they are completed, then continue routing work.

## Previous checkpoint: TomTom shared waypoints and options help 0.9.0, 2026-10-26

Completed: switched live waypoint creation/storage/map pins to TomTom, and reads
its existing/native-created points for our shared compass. No duplicate map pins.
New points enable live display and leave demo; nearest 20 locatable points enter
the bar, filtered to the forward half. Group tracking/appearance stays independent.

Menus: cyan launcher > Waypoints & help shows the configured map modifier (default
Alt + right-click), numbered creation steps, automatic bar sync and character-facing
visibility note. Both main and waypoint menus link to native TomTom settings.
The retained Edit window supplies name and ten texture choices missing from its
context menu. Save/Enter commits, Cancel/X/Escape discards. Keep current preserves
native theme/custom texture/portrait. TomTom handles its own themes, map sizes and
profile persistence; group-member glow/flash/class colors do not style its points.

Removed independent waypoint live CRUD, Alt-left-click handler, custom waypoint
map projection/renderer, map-pin Edit handlers and dead style branches. Legacy
GroupCompassWaypointsDB records are retained unchanged for once-only confirmed
API import, not a second live store. Imported deletions are not resurrected. Without
TomTom, group tracking works and waypoint help says enable/restart; no new fallback.

Bridge details: optional dependency and capability guards; exposed waypoints/UID
layout read for enumeration (a provider coupling, not a dedicated list API). No
private frame/profile-key mutation. API Add/Remove owns registry changes. Since
titles form TomTom's keys and no Rename method exists, rename adds/validates first,
rejects existing UID/key collisions and removes original last. Same-name icon edits
refresh the same UID via ClearWaypoint/SetWaypoint and restore options on failure.
Callbacks/persistence/unknown fields and reload arrow option are preserved. A public
SetCrazyArrow post-hook tracks known arrow references; if an existing active arrow
is unknown, rename explicitly asks to clear it first. Other-addon-owned points are
read-only here. Session IDs can change on TomTom reload/profile changes; routes
remain session-only. No copies of TomTom code/artwork were redistributed or edited.

Files created this task:

- GroupCompass/TomTomBridge.lua; tests/tomtom_test.lua;
  scripts/check_tomtom_offline.py;
  docs/research/tomtom-integration-2026-10-26.json; generated dist/GroupCompass-0.9.0.zip.

Files modified this task (earlier uncommitted work preserved):

- GroupCompass/Waypoints.lua, WaypointUI.lua, Core.lua, Maps.lua, Routing.lua,
  Options.lua, MarkerStyle.lua and GroupCompass.toc.
- tests/waypoints_test.lua, waypoint_ui_test.lua, maps_test.lua, options_test.lua,
  style_test.lua, core_test.lua and classic_test.lua; scripts/check_structure.py.
- README.md, docs/TESTING.md, docs/PROJECT_STATUS.md.
- docs/project-memory/00_START_HERE.md, 01_PRD.md, 02_DESIGN.md,
  03_ACTIONS_AND_TODOS.md, 04_PROGRESS_AND_DECISIONS.md,
  archive/2026-10-26_COMPLETED.md and drive-manifest.json.

Checks run:

- python scripts/run_tests.py: PASS all 17 Lua 5.1 suites. Covers configured help,
  settings links, external addition detection, real facade/editor interactions,
  names/UTF-8, shared CRUD, cancellation, icons/portrait preservation, collisions,
  failed add/icon restoration, foreign ownership, arrow references, nearest cap,
  unavailable/secret data, migration/removal/no-resurrection and unchanged groups.
- python scripts/check_tomtom_offline.py with the installed Classic TomTom path:
  PASS, actual TomTom.lua Add/Remove/registry/persistence methods; UI pins doubled.
  The version guard initially caught an external v4.3.12-to-v4.3.13 update. Re-audit
  found identical TomTom.lua hash and the same dependent icon/settings contracts;
  final v4.3.13 composition passes. Not a native renderer/HBD/map-click/gameplay test.
- python scripts/build_zip.py: PASS structure, Classic/Forever TOC order, XML,
  artwork, no orphan runtime files and ZIP integrity/entries/source bytes.
- git diff --check: PASS. Reviewed task changes against start-of-task contents and
  tracked diff; searched callers for deleted HookMap/MapMembers/pin Edit paths.
  No competing waypoint subsystem remains. Existing unrelated work left intact.
- Authorized exact-target clean install: PASS version 0.9.0, all 29 installed files
  match source SHA-256. No backup; TomTom, other addons and WTF untouched. No Git
  stage/commit/push. Provider fingerprint evidence is in docs/research JSON.

Tony's native check (GC-212): fully restart, confirm /gcompass status 0.9.0, then
cyan button > Waypoints & help. Press M and Alt + right-click a zone-map spot (or
the displayed configured shortcut). Face the point with the character; it should
appear automatically in our list/bar. Edit its name/icon, Cancel a draft, open
TomTom settings, reload and remove. Check migration and no duplicate pins. Other
worlds/behind/over nearest-20 cap omit bearings. Detailed steps: docs/TESTING.md.

Remaining: native WoW layout/click/focus/HBD/bar/persistence/migration acceptance
is unverified. GC-108 implementation archived as GC-019; GC-208/211 superseded by
GC-212 rather than claimed passed. Next priority is that gameplay check, fixing
any observed issue, then the separately pending SPF Hardcore compatibility and
supported next-turn contract (GC-105/106/210). No live golden route was enabled.

## Previous checkpoint: waypoint editor 0.8.1, 2026-10-26

Completed: name and ten-icon editing for personal waypoints. Alt-click map creation
opens the editor; later left-click either map icon or use Waypoints > Edit. Save/
Enter commits, Cancel/X/Escape discards edits. New points remain saved as default
pins when cancelled. Names update both map tooltips and bar; shapes update both maps.
ID/location/unknown fields and character storage are preserved. Invalid stored
icons fall back; invalid updates reject without mutation. No route restart or new
provider capability. Existing member styles/sizes/effects remain usable.

Root cause: map creation supplied no name input, the list had no edit action and
Waypoints.marker hardcoded pin. Reused shared sanitation and existing icon catalog;
added one editor to WaypointUI and public Find/Icon/Update helpers. MapCanvas uses
its native OnClick callback; minimap waypoint markers accept inside left-release,
party markers pass clicks through. Full native behavior remains a manual gate.

Files changed this task (prior 0.6.x–0.8.0 work preserved):

- GroupCompass/Waypoints.lua, WaypointUI.lua, Maps.lua, GroupCompass.toc.
- tests/waypoints_test.lua, waypoint_ui_test.lua, maps_test.lua, classic_test.lua.
- README.md, docs/TESTING.md, docs/PROJECT_STATUS.md.
- docs/project-memory/00_START_HERE.md, 01_PRD.md, 02_DESIGN.md,
  03_ACTIONS_AND_TODOS.md, 04_PROGRESS_AND_DECISIONS.md,
  archive/2026-10-26_COMPLETED.md and drive-manifest.json.
- Generated dist/GroupCompass-0.8.1.zip; no runtime modules/assets/dependencies added.

Checks actually run:

- Focused Lua 5.1 execution via project-local lupa for waypoint, editor and map
  suites: PASS. Real editor/storage and lazy map-first composition, all ten tiles,
  Save/Cancel/Enter/Escape, draft isolation, deletion, reload, UTF-8, empty names,
  edit at capacity, legacy/bad icon fallback, invalid choice rejection, map events
  and party-marker reuse/pass-through are covered.
- python scripts/run_tests.py: PASS all 16 Lua 5.1 suites. Final added lazy-entry
  case also passed its focused suite. WoW frame/map/API behavior is simulated.
- python scripts/build_zip.py: PASS structure/TOC/XML/artwork and ZIP integrity,
  entries and byte-for-byte source match.
- git diff --check: PASS; reviewed task-specific source/test diff against starting
  contents, final tracked diff and affected callers. No duplicate editor or orphan.
- Exact-target PowerShell clean install: PASS, version 0.8.1 and all 28 files
  SHA-256 match source. No backup; other addons and WTF untouched. No Git mutation.

Tony's verification: /reload then /gcompass status (0.8.1; restart if metadata is
stale). Press M, open zone, Alt-left-click; name Camp, choose Star, Save. Reopen from
world pin/minimap/list Edit, try Cancel/Enter/Escape, then reload for persistence.
Check readable palette/layout/focus and unchanged ordinary map/group behavior.
Detailed steps: docs/TESTING.md. Native gate GC-211 is open; implementation GC-107
is recorded in completed archive GC-018. No native 0.8.1 gameplay claim.

Remaining/next: Tony's native editor test first; resolve any observed errors, then
resume provider-local Hardcore routing compatibility GC-105/106/210. Golden routes
and next-turn navigation remain unavailable in the current Hardcore provider setup.

## Previous checkpoint: native probe and optional routing bridge 0.8.0, 2026-10-26

Confirmed screenshot output: SPF: function function nil nil. canaccessvalue and
C_EncodingUtil.DecompressString exist; C_Map.GetUserWaypoint and
C_SuperTrack.GetHighestPrioritySuperTrackingType are unavailable. This does not
establish namespace absence, decode success, remaining API availability or client
build. SPF v1.22.4 still has unguarded uses in JourneyGuide.lua; unchanged native
guidance cannot run here. No further chat probe needed for this initial finding.

Implemented GroupCompass/Routing.lua, optional public API v1 discovery and saved
point Navigate/Replace/Stop/status. New same-baseline cyan next step consumes only
the proposed GetGuidance result; validates version, world space and readable finite
data. Clear on combat/lost ownership/inactive/missing data. Keep route-turn points
out of party/map samplers. Missing provider/getter and external errors remain visible.
Off/demo/removal stop only our owned route; cancellation refusal remains visible.
Route selection is session-only. New optional TOC dependency; no new library/data.

Created GroupCompass/Routing.lua, tests/routing_test.lua,
docs/CLASSIC_ROUTING_COMPATIBILITY.md, docs/research/classic-routing-probe-2026-10-26.png
(copy of Tony's supplied image), its JSON sidecar, and
 docs/project-memory/archive/2026-10-26_COMPLETED.md. Modified Core.lua, WaypointUI.lua,
GroupCompass.toc; tests/classic_test.lua, core_test.lua, waypoint_ui_test.lua;
scripts/check_structure.py; README.md, docs/TESTING.md, ROUTING_FEASIBILITY.md,
ROUTING_TEST_RESULTS.md, integrations/ShortestPathForever/README.md, this file,
five active memory Markdown files and drive-manifest.json. Built dist/GroupCompass-0.8.0.zip.
Prior 0.6.x/0.7.0 uncommitted changes preserved; no staging/commit/push. No SPF edit.

Verification: focused routing/core checks PASS; python scripts/run_tests.py PASS
all 16 Lua 5.1 suites. Actual consumer + proposed getter composition passes with
C_Map/C_SuperTrack absent, alongside missing/version/late provider, normalized named
input, explicit replacement, cancellation refusal, removed point, foreign ownership,
provider errors/rejection, combat resume, remote/secret clearing and window controls.
python scripts/build_zip.py PASS, structure/TOC/XML/artwork + ZIP integrity/paths/source
bytes. git diff --check PASS. Reviewed final tracked diff and new Routing module.
No duplicate pathfinder, fake native globals or orphan runtime module introduced.

Final clean replacement of only the exact authorized Classic GroupCompass directory
passed all 28 file SHA-256 matches; no backup. Other addons and WTF untouched. An
initial preflight ZIP was preserved locally before final removed-route status cleanup;
only final 0.8.0 is installed/current package. No further runtime edit after final install.

Manual GC-209: fully restart, /gcompass waypoints, check Navigate/Replace/Stop/status
and safe missing-provider behavior; /gcompass route status gives same status. Existing
saved pins, demo, class colors and maps must remain usable. No live golden route or
native next-step test is available in current unported Hardcore. Provider GetGuidance
remains an uninstalled/unadopted draft; full Classic port and native provider navigation
are open GC-105/106/210. No live 0.8.0 UI/provider validation was claimed.

Next: native controls/fallback review, provider-local non-native guidance adaptation
and remaining Classic API/data audit, supported getter/build, then full Forever route
and transport/cross-continent acceptance. Detailed evidence: docs/CLASSIC_ROUTING_COMPATIBILITY.md.

## Previous checkpoint: guidance prototype and testing, 2026-10-24; installed 0.7.0

Tony selected reuse of the optional SPF public API and accepts combat deferrals
for waypoint routing. Existing no-auto-pause party/member behavior stays unchanged.
Prepared an additive provider-side GetGuidance(owner) prototype returning copied
current/next-turn, step-end and destination world coordinates. It declines foreign
ownership, combat, corpse-run borrowing, inactive and invalid targets. No private
frames/hooks or duplicate pathfinder. Not installed or accepted upstream; public
route controls and our top-bar consumer remain open as GC-104/105.

New files: integrations/ShortestPathForever/GuidanceAPI.lua and README.md,
tests/guidance_api_test.lua, scripts/check_spf_offline.py,
docs/ROUTING_TEST_RESULTS.md and docs/research/spf-offline-results-2026-10-24.json.
Created generated dist/GroupCompass-Routing-Research-2026-10-24.zip; seven entries
passed integrity and source-byte checks. This is a research artifact, not a release.
Modified docs/ROUTING_FEASIBILITY.md, this checkpoint, five active memory Markdown
files, archive/2026-10-24_COMPLETED.md and drive-manifest.json. Prior source/tests/
artwork worktree changes preserved. No installed-addon edits, third-party source
copy, dependency, stage, commit or push; source/package/installed addon remains 0.7.0.

Checks: focused guidance test via project-local lupa.lua51 PASS; then
python scripts/run_tests.py PASS all 15 Lua 5.1 suites (14 existing plus prototype).
python scripts/check_structure.py PASS. git diff --check PASS. Reviewed new source,
contract tests, runtime exclusion, fingerprints and changed documentation. No new
runtime file or obsolete implementation was introduced. No release rebuild/install
needed because the provider prototype is outside GroupCompass.toc and package.

Real-engine command: python scripts/check_spf_offline.py <installed SPF directory>
PASS, with actual installed v1.22.4 terrain and search modules loaded read-only.
Shadowglen/Dolanaar-area: 9 points, searched cost 720.98 yd; Coldridge/Kharanos-area:
23 points, 1198.37 yd; Goldshire/Stormwind: 17 points, 1073.48 yd. Missing terrain
returned nodata. Real transport planner produced a 5-leg intercontinental boat
plan; endpoint walking legs estimated, no known flight paths or live boat clocks.
Raw output/source hashes saved. This does not prove native path safety, timing,
UI, API.Navigate or client compatibility. Development runtime reuses existing
Lupa plus Python standard base64/zlib; these adapters cannot run inside WoW.

Blizzard confirms beta closed October 23, name creation October 27, world launch
November 4. No public Forever gameplay test realm was established. Recommend
offline engine coverage plus existing Classic UI checks now. Full provider port
is plausible but unproven: encoding, native waypoint/supertracking/navigation and
other client APIs require live inventory before scope is known. A four-API
read-only WoW chat probe was requested asynchronously; output is still pending.
No quick-port claim or promise that another WoW version proves Forever is made.

Next: implement owner-scoped Navigate/Stop adapter, establish/load the supported
getter and bar consumer, use the pending probe to bound any Classic test adapter,
then execute local/cross-continent and combat-resume acceptance in native Forever.
Completed prototype/offline work is GC-016; native/consumer gates remain active.

## Previous checkpoint: routing feasibility, 2026-10-24; installed 0.7.0 unchanged

Completed the requested installed-addon inspection. Found Shortest Path Forever
v1.22.4 in the Forever AddOns folder (interface 16001). It already accepts arbitrary
map destinations and plans local/cross-continent travel. Public API.Navigate can
accept our existing saved point coordinates. Recommended an optional Navigate/Stop
adapter; a complete standalone engine is a separate architecture decision.

Two material limits remain: next-turn coordinates/geometry are not exposed in the
public API, and searches/progress/map refresh defer in combat. Classic Hardcore
compatibility is not established. No runtime feature, third-party source copy,
installed-addon edit, dependency, build/version bump or Git mutation this task.
Existing uncommitted 0.6.x/0.7.0 source/tests/artwork changes were preserved.

Created docs/ROUTING_FEASIBILITY.md and
 docs/project-memory/archive/2026-10-24_COMPLETED.md (GC-015 completed research).
Updated this checkpoint, project-memory 00_START_HERE.md, 01_PRD.md, 02_DESIGN.md,
03_ACTIONS_AND_TODOS.md, 04_PROGRESS_AND_DECISIONS.md, and drive-manifest.json.
GC-104/105/106 track proposed integration, next-target API and combat/client policy.
No completed-implementation claim follows from the completed investigation.

Checks: read-only Python source probe PASS, installed API v1/minor1, Navigate
signature, ten public functions, no exported GuideTargets; 27 navigation Lua files,
11,882,769 bytes. python scripts/check_structure.py PASS. git diff --check PASS.
Final documentation diff reviewed; no new runtime/duplicate implementation created.
No Lua suite rerun or package/install was needed for documentation-only changes;
prior 14-suite release evidence remains historical. Initial git status in the
non-repository parent failed, then succeeded in the active checkout; missing search
paths were corrected using the installed TOC. No unresolved check failure.

Tony's next native check: in Forever, Shift-click a nearby zone-map point (use
/path way instead if another addon intercepts clicks), then a zone-map point on
the other continent, to exercise the existing provider before integration. Record
actual available legs and combat behavior. No exact starter-to-continent itinerary
was executed here. Prioritize the optional adapter after the dependency/continuity
tradeoff is selected, then supported next-target output, then native route coverage.

## Previous checkpoint: personal waypoints, version 0.7.0

Implemented personal waypoints on the world map, minimap and shared horizontal
compass bar. Gold pins and [Wnumber] names distinguish waypoints from members.
Alt-left-click a zone map, save the current location in the Waypoints window, or
use /gcompass waypoint here Camp. /gcompass waypoints opens the list/removal UI;
/gcompass waypoint 45 60 Camp uses percentages in the player's current zone.
Up to 20 points persist per character. Adding a real point exits demo, enables
live views and refreshes immediately; removing points refreshes all views.

Created GroupCompass/Waypoints.lua, GroupCompass/WaypointUI.lua,
tests/waypoints_test.lua and tests/waypoint_ui_test.lua. Modified Core.lua,
Maps.lua, MarkerStyle.lua, Options.lua, GroupCompass.toc, scripts/check_structure.py,
tests/classic_test.lua, core_test.lua, maps_test.lua, style_test.lua and
options_test.lua. Updated README.md, docs/TESTING.md, FEASIBILITY.md, this file,
six core project-memory Markdown files and drive-manifest.json. Built
 dist/GroupCompass-0.7.0.zip. Earlier 0.6.x work remains uncommitted and preserved;
no staging, commits, push, dependencies or unrelated cleanup this task.

Native C_Map conversions supply world-space bearings and cross-map projections;
no guessed positions or cross-continent bearings. Same-map pins use their saved
normalized coordinates during transient conversion failure. Unsupported maps or
unreadable coordinates are rejected or unavailable. Points behind the character
are outside the bar's existing forward-facing view. No waypoint sharing yet.

Checks: python scripts/run_tests.py PASS, all 14 Lua 5.1 suites;
python scripts/check_structure.py PASS (TOC order, XML, assets and runtime orphans);
python scripts/build_zip.py PASS (integrity, paths and source-byte agreement);
git diff --check PASS. Reviewed waypoint modules, affected callers, persistence,
map projection, input hooks, UTF-8 labels, sampler ownership and task diff.
Coverage includes CRUD/reload/character DB, conversion/facing/turn/walk, map input,
missing data, UI, gold pin override, demo recovery and merged-array isolation.
Clean-installed 27 runtime/art files in the exact authorized Classic GroupCompass
directory; all match source by SHA-256. No backup; other addons/WTF untouched.

Manual gate GC-208 remains open: fully restart WoW for new TOC/modules/character
SavedVariables. Save Camp with /gcompass waypoint here Camp, walk away, turn toward
it and inspect both maps plus the top bar. Alt-click a zone map, remove a point,
/reload and verify persistence and character isolation. Check mixed party markers,
combat/instances and unavailable coordinates. Automated Lua stubs do not verify
native client rendering/API behavior. Forever is still unverified. Prioritize
this native smoke test, then the existing appearance and live-party checks.

## Previous checkpoint: colored minimap launcher, version 0.6.1

Tony requested color instead of the white-looking launcher. Previous tint was
pale gold. Options.lua now tints the head-and-shoulders icon saturated cyan
(0.1, 0.8, 1), over dark teal (0.02, 0.16, 0.22), keeping the gold rim.

Changed this task: GroupCompass/Options.lua, GroupCompass/GroupCompass.toc,
tests/classic_test.lua (version fixture), README.md, docs/TESTING.md, this checkpoint,
six core project-memory Markdown files and drive-manifest.json. Built
dist/GroupCompass-0.6.1.zip. All prior 0.6.0 changes/notes were preserved; no new
dependencies, staging, commits or push. No new behavior test mirrors the RGB literals.

Verification: python scripts/run_tests.py PASS, all 12 Lua 5.1 suites;
python scripts/check_structure.py PASS; python scripts/build_zip.py PASS, archive
integrity/paths/source bytes; git diff --check PASS. Reviewed the scoped RGB/version
edits against the already-reviewed options implementation. Final clean install
contains 25 files matching source by SHA-256; no backup. Initial install attempt
was not executed because automatic approval review hit a usage limit. Tony asked
to continue; the normal approved retry succeeded. Native color/contrast review is
still open under GC-207. Run /reload to inspect the launcher.

## Previous checkpoint: marker options and default person, version 0.6.0

Tony selected head & shoulders and requested a minimap-border button opening
simple icon/size/effect/color options. Implemented a one-page 430x490 panel with
live minimap/world-map previews, ten original marker styles, separate 12–40 size
sliders, None/Glow/Slow flash, Class/Party/Gold/Cyan/Pink/White colors, reset, close
and Escape. Defaults are person, minimap 20, world 24, no effect and class colors.
GroupCompassDB saves appearance and draggable border-button angle across reload.
/gcompass, options and config open the panel without enabling a hidden compass.
Map tooltip identity remains available; compass names keep class colors.

Added runtime modules GroupCompass/Settings.lua, MarkerStyle.lua and Options.lua;
twelve original 32-bit TGA assets under GroupCompass/Textures; generator
scripts/build_icons.py; tests/settings_test.lua, style_test.lua, options_test.lua.
Modified Core.lua, GroupCompass.toc, Maps.lua and Projection.lua; size-aware inset
retains large markers. Maps use pooled styles and stop flash on hide/release.
Modified scripts/build_zip.py and check_structure.py, tests/classic_test.lua,
core_test.lua, maps_test.lua and projection_test.lua. Updated README.md,
docs/FEASIBILITY.md, TESTING.md, this checkpoint, six project-memory Markdown files
and drive-manifest.json. Generated dist/GroupCompass-0.6.0.zip. Pre-existing
uncommitted marker-exploration notes in 02_DESIGN.md were preserved and contextualized.
No new dependencies, staging, commits, pushes, or unrelated source cleanup.

Checks: python scripts/run_tests.py PASS, all 12 Lua 5.1 suites. New UI regression
caught first-click menu logic comparing two nils; fixed and retested. Coverage
includes saved reload/reset/invalid settings, menu choices, live previews, independent
sizes/colors, border dragging/hiding, effects without per-tick restart, hide/release
cleanup and larger minimap edge clearance. python scripts/build_icons.py PASS;
python scripts/check_structure.py PASS, texture headers/alpha/paths/TOC/XML/orphans.
python scripts/build_zip.py PASS, runtime/artwork ZIP paths, integrity and source
byte agreement. Texture contact sheet visually inspected via a standard-library
PNG renderer after optional Pillow proved unavailable; no dependency was added.
git diff --check PASS. Tracked diff and untracked modules/tests reviewed directly.

Final installation: clean-replaced only the authorized Classic GroupCompass folder;
25 runtime/artwork files match source by SHA-256; no backup. A preflight ZIP was
retained locally under a distinct name before final drag-hide cleanup was packaged.

Native verification remains GC-207: fully restart WoW for TOC/SavedVariables/TGA,
click the gold person minimap-border button (fallback /gcompass options), check
previews, all controls, actual grouped map markers, saved reload, dragging, Escape,
animation/pin reuse, UI scale and addon skins. Local mocks do not prove native UI
appearance, combat frame behavior or Forever compatibility. No synthetic markers
were placed onto maps. Saved appearance is account-wide; compass layout unchanged.

Memory closeout: native project Doc updated through 21 scoped paragraph groups
with revision guard; readback verified all 193 expected paragraphs, heading styles
and list membership. Six Markdown mirrors, checkpoint and manifest updated in place.
0.6.0 package stored in Work; 0.5.2 moved to Archive with verified parent metadata.

## Previous checkpoint: initial local check-in of 0.5.2

Tony requested "check in our code now" on 2026-10-23. This authorizes staging and
a local commit. No remote push was requested. Initial repository has no prior
commits on main; origin is Dax000ah/wow_addons. Existing Git author/committer
configuration is available. No implementation changes were needed for check-in.

Included: addon runtime source/XML/TOC, nine Lua suites, three Python scripts,
development requirements, .gitignore, AGENTS.md, README, engineering docs and
project memory/design assets. Generated release ZIPs, logs, .test-tools and Python
caches remain ignored. Source is 0.5.2; marker styles are proposals only.

Re-ran python scripts/run_tests.py: PASS, all nine Lua 5.1 suites. Re-ran python
scripts/check_structure.py: PASS. Credential-pattern scan of nonignored source/
documentation found no private-key/token pattern matches (not a comprehensive
security audit). Staged inventory/diff and whitespace checks are the final commit
gate. git log -1 and git status --short identify the final commit and clean tree.
Project-memory edits for this check-in affect the index, active actions, progress
record and this checkpoint. Native combat/instance/map/Forever checks stay open.
No addon reinstall is needed for this Git-only checkpoint.

## Previous checkpoint: continuous tracking, version 0.5.2

Tony explicitly requested no automatic combat/instance pause. Root cause: two
blanket checks in Tracking.PlayerState and Tracking.MapMembers disabled otherwise
valid data. Removed both gates; all existing coordinate/secret/offline checks stay.
Compass, demo and map sampling continue when data is valid. Missing coordinates
clear affected markers and recover on the next refresh; remote-label behavior is
preserved. No attempt to bypass client restrictions or invent unavailable data.

Files changed: GroupCompass/Tracking.lua, GroupCompass/GroupCompass.toc,
tests/tracking_test.lua, tests/demo_test.lua, tests/core_test.lua, tests/classic_test.lua, README.md,
docs/TESTING.md, docs/FEASIBILITY.md, this checkpoint, the six core memory Markdown
files and drive-manifest.json. Added dist/GroupCompass-0.5.2.zip. Unrelated source
and old packages preserved. No dependencies or Git state-changing operations.

Checks: new combat/instance assertions first failed against old implementation.
python scripts/run_tests.py then passed all nine Lua 5.1 suites. Tests cover valid
tracking in combat/instances, missing-data clearing/recovery in those contexts,
map sampling, demo anchor retention, remote members and Classic startup. Commands
python scripts/check_structure.py and python scripts/build_zip.py passed: runtime
references/order/XML, no orphans, ZIP integrity and source-byte agreement. Exact
Classic folder clean-installed: ten files verified by SHA-256, no backup created.
Git status remains all untracked; tracked diff/check cannot assess untracked code,
so affected implementations and callers/tests were reviewed directly.

Native test remains GC-204: /reload, confirm 0.5.2 with /gcompass status, verify
valid tracking through combat and a shared instance and unavailable-data recovery.
An instance/client may still withhold coordinates, and different coordinate spaces
cannot produce a valid shared bearing. Map frame behavior during native combat
requires client verification. Remaining native layout/map/Forever checks stay open.

Project-closeout and Google Drive/Docs skills applied. Local and Drive memory
record this policy change; completed implementation GC-010 is archived separately
from the pending native verification.

Drive closeout: 15 scoped native Doc edits with revision guard, readback text and
native heading/list membership verified. Updated six Markdown mirrors, manifest
and checkpoint in place. Uploaded 0.5.2 to Work and moved 0.5.1 to Archive with
parent readback verified. Local and Drive records remain dated mirrors.

## Previous checkpoint: remote-member labels, version 0.5.1

Tony confirmed his unavailable member was on another continent and approved a
name/continent label. The previous implementation combined all missing world
coordinates and world-ID mismatches into one generic unavailable count.

Tracking now resolves player/party UI-map ancestry to a named continent. Different
known continents identify a remote member even without world coordinates. Known
world-ID mismatches use "Different world area" if no continent name is available.
Offline/unknown states stay unavailable. No remote bearings/distances are invented;
normal tracking resumes without stale labels. Existing strip hover/status displays
these messages; mixed groups keep local markers and remote text in hover/status.

Changed: GroupCompass/Tracking.lua, GroupCompass/GroupCompass.toc,
tests/tracking_test.lua, tests/classic_test.lua, README.md, docs/TESTING.md,
docs/FEASIBILITY.md, docs/PROJECT_STATUS.md, all six core project-memory Markdown
files and drive-manifest.json. Generated dist/GroupCompass-0.5.1.zip. Unrelated
implementation files and prior release packages were preserved. No dependencies,
Git staging, commits or pushes.

Verification: new remote-label regression initially failed against the old code.
python scripts/run_tests.py passes all nine Lua 5.1 suites after implementation
and updating the old mismatch assertion to the approved behavior. Coverage includes
missing world/API data, known continents, unknown/offline distinction, cyclic
map ancestry, secret values, raid API boundary, mixed groups and local resumption.
python scripts/check_structure.py and python scripts/build_zip.py passed; package
entries/integrity/source-byte checks passed. Clean-installed exactly ten runtime
files in the authorized Classic folder; SHA-256 source matches passed, no backup.
All project files remain untracked; tracked diff/check commands show no tracked
changes, so implementation/tests were reviewed directly. No runtime orphan added.

Native validation remains open as GC-206: /reload, /gcompass status with the current
distant member, inspect remote label and then meet in the same world area to test
resumption. Continent names depend on actual Classic API data; no lookup result
means the safe fallback or unavailable state. Existing movement/map/Forever checks
remain open. Project-closeout and Google Drive/Docs skills were applied.

Memory closeout: native Doc updated in place with a revision guard and verified
against all expected paragraph text, heading styles and list membership. Six
Markdown mirrors, manifest and this checkpoint updated in place; 0.5.1 package
stored in Work, 0.5.0 moved to Archive with parent metadata readback verified.

## Previous checkpoint: shared horizontal baseline, version 0.5.0

Tony supplied annotated and clean Enshrouded HUD references and explicitly asked
for every person to share the same horizontal plane. The old Core.lua stagger
formula assigned each member a different Y. A new regression assertion reproduced
that mismatch before changing the code.

Implemented a 620-by-46 UI-unit strip (previously 620-by-130), positioned closer
to the top with a subtle background and center cue. Every bearing tick shares
one Y and retains its true X. Names share one row; distances share one row. Removed
the large normal-state title/status block. Empty/paused/behind-only text fits in
the same strip. Label collisions use deterministic center/distance/slot priority;
no bearing is moved to fake separation. Full class-colored names and distances
remain available on hover, including all members at a coincident bearing. Exact
coincident ticks can overlay. Native clipping, mouse behavior and appearance still
need Tony's client review. These references do not imply waypoint integration.

Files changed in this task:

- Added `GroupCompass/Layout.lua` and `tests/layout_test.lua`.
- Modified `GroupCompass/Core.lua`, `GroupCompass/GroupCompass.toc`,
  `tests/core_test.lua`, `tests/classic_test.lua`, `scripts/check_structure.py`,
  `README.md`, `docs/FEASIBILITY.md`, `docs/TESTING.md`, and this checkpoint.
- Updated the six core Markdown memory files under `docs/project-memory/` and
  `drive-manifest.json`; added local reference assets
  `assets/enshrouded-hud-annotated.png` and `assets/enshrouded-hud-clean.png`.
- Generated `dist/GroupCompass-0.5.0.zip`. Prior packages and unrelated files
  were preserved. No dependency, staging, commit or push changes.

Checks completed:

- `python scripts/run_tests.py`: PASS, nine Lua 5.1 suites. Coverage includes the
  previously failing shared-baseline requirement, fixed strip dimensions, identical
  tick/name/distance Y positions, single-row collision rules, full-name hover at
  coincident bearings, Classic startup, movement demo, live data and maps.
- `python scripts/check_structure.py`: PASS, interfaces, TOC order, XML template,
  runtime paths and absence of orphan runtime files.
- `python scripts/build_zip.py`: PASS, 0.5.0 archive integrity, paths and exact
  runtime source-byte agreement.
- Clean-installed 0.5.0 in Tony's exact Classic GroupCompass directory, after
  resolving/validating the path and rejecting links. Exactly ten runtime files
  match source by SHA-256; no new backup or unrelated addon change occurred.
- Git inspection: all project files remain untracked, so tracked diff commands
  provide no untracked-file validation. Source/call paths were reviewed directly.

Memory update: retain the supplied Enshrouded references in Drive Design and local
assets, update current requirements/design/progress, and archive GC-008's completed
implementation only. GC-101/GC-103 remain active for native validation; further
styling and minimap collision work remain open. The local memory files and Drive
Doc are dated mirrors, not a background sync service.

Drive closeout: updated the existing native Doc in 23 scoped paragraph groups
with a revision guard. Readback matches all 170 expected paragraphs, native
heading styles and bullet membership. Uploaded both Enshrouded reference images
to Design and the 0.5.0 package to Work; moved the prior 0.4.1 package to Archive.
The six Markdown mirrors, checkpoint and manifest were updated in place.

Next verification: restart WoW for Layout.lua, run `/gcompass demo reset`, and
check that A/B/C share one horizontal marker line with one common name row and
one common distance row. Turn/walk, hover, then test crowded real members. Native
appearance/hover, real-party map behavior and Forever remain unverified.

## Previous checkpoint: moving solo demo and class colors, version 0.4.1

Tony confirmed native Classic static-demo rendering in a screenshot, then reported
that it did not move. The root cause was the prototype's hardcoded sample angles
and distances. Version 0.4.0 replaced those with fixed simulated world locations,
using current player state and shared bearing math. Turning moves labels; walking
changes distances. `/gcompass demo reset` reseeds samples. World-space changes
reseed automatically; unavailable data/combat/instances pause without fabricated
readings. Samples are A/B/C so names stay valid after changing relative direction.

Version 0.4.1 implements Tony's next preference: real members use class colors by
default with their names on the compass and in map/minimap hover labels. Modern
and Classic class-color APIs are supported, with slot colors as a safe fallback.
Demo colors remain synthetic. Existing map behavior is retained.

Tony also requested a thin horizontal slice and nicer presentation. That design
requirement is recorded in project memory and the active queue, not implemented.
The current installed overlay remains the tall prototype.

Changed in this combined follow-up: added `GroupCompass/Demo.lua`,
`tests/demo_test.lua`, `AGENTS.md`, and the following local project-memory files:
`docs/project-memory/00_START_HERE.md`, `01_PRD.md`, `02_DESIGN.md`,
`03_ACTIONS_AND_TODOS.md`, `04_PROGRESS_AND_DECISIONS.md`,
`archive/2026-10-23_COMPLETED.md`, and `drive-manifest.json`. Preserved design
references locally as `assets/classic-tall-prototype.png` and
`assets/earlier-compass-concept-fragment.html` under that memory directory.
Modified `GroupCompass/Tracking.lua`, `GroupCompass/Core.lua`, `GroupCompass/Maps.lua`,
`GroupCompass/GroupCompass.toc`, `tests/core_test.lua`, `tests/classic_test.lua`,
`tests/tracking_test.lua`, `tests/maps_test.lua`, `scripts/check_structure.py`,
`README.md`, `docs/FEASIBILITY.md`, `docs/TESTING.md`, and this checkpoint.
Generated versioned 0.4.0 and 0.4.1 ZIPs; earlier artifacts and unrelated files
were preserved. No new runtime or test dependencies were added.

Verification:

- `python scripts/run_tests.py`: passed all eight Lua 5.1 suites, including solo
  world anchors/turning/walking/reset, unchanged live tracking, class-color API
  variants, unavailable/secret data, map lifecycle and class-colored hover names.
- `python scripts/check_structure.py`: passed interfaces, TOC order, XML declaration,
  runtime-file presence and no orphan runtime files.
- `python scripts/build_zip.py`: passed for both new versions; current 0.4.1 archive
  integrity, entry paths and byte-for-byte source matching verified.
- Clean-installed 0.4.1 into the exact named Classic GroupCompass folder. All nine
  installed runtime files match source SHA-256 hashes. No backup created; no other
  addon folder touched. No stage, commit or push performed.
- Native moving-demo, real-party class/name/map behavior and Forever remain
  unverified. API-double tests and installed-file hashes are not native validation.

Project memory lives in Google Drive `ChatGPTStorage / Development / Group Compass`
with a native project-memory Doc and Requirements/Design/Work/Archive areas.
The Drive folder and Doc links, confirmed requirements and working preferences
are indexed in `docs/project-memory/00_START_HERE.md`. Local Markdown mirrors are
offline-readable snapshots; remote synchronization/offline Google Docs settings
are not automatically enabled by connector writes. Existing Wow Forever Drive
notes were preserved.

Drive closeout: readback of the native project-memory Doc exactly matched the
authored text, with named headings and native list items. Folder listings verified
the root Doc/index, Requirements PRD, Design brief and reference assets, Work queue,
progress/checkpoint/current package, and Archive completed records plus releases
0.1.0–0.4.0. Local `drive-manifest.json` records observed file/folder IDs for future
in-place updates. This is a dated memory snapshot, not a background sync service.

Next: Tony restarts the client, runs `/gcompass demo`, turns the character, walks
and tests reset. Then implement/review the thinner horizontal layout and validate
real-party behavior with a second player. Keep the open native tests on the active
queue even though their implementation work has been archived as locally checked.

## Previous checkpoint: Classic Hardcore startup support, version 0.3.0

Installation follow-up: at Tony's explicit request, cleared the contents of
`C:\Program Files (x86)\World of Warcraft\_classic_era_\Interface\AddOns\GroupCompass`
and installed exactly eight 0.3.0 runtime files: `GroupCompass.toc`, `Compat.lua`,
`Direction.lua`, `Projection.lua`, `Tracking.lua`, `Maps.lua`, `Maps.xml`, and
`Core.lua`. Resolved the exact target and checked for links before clearing it;
file count and SHA-256 comparisons against project source all passed. No other
addon folders were touched. Tony requests clean replacement of this exact addon
directory without new backups for subsequent installs in this task. An archive
created before that instruction remains in project `dist/`; it was not deleted.
Client restart and live verification are still required. No runtime source changes
were made during this installation follow-up.

Tony's screenshots identify Classic 1.15.9/build 70003/interface 11509, show the
old addon as out of date, and show an unrecognized `/gcompass demo` command.
The old manifest advertised only Forever's 16001 interface. That mismatch is
confirmed; the native client's exact refusal/abort reason was not captured.
`/console scriptErrors 1` normally gives no chat confirmation and is not itself
evidence of a failure. No other installed addons were changed.

Implemented: the manifest advertises both 11509 and 16001; client metadata works
through either API generation; successful startup announces the installed addon
version and solo-demo command. Classic minimap geometry has an Era-only fallback
using documented zoom/diameter constants, with mode detection, caching, original
zoom restoration, and a guard against synchronous probe-event reentry. Native
radius APIs remain preferred. Existing demo and tracking behavior are preserved.

Files in this follow-up:

- Added `GroupCompass/Compat.lua`, `tests/classic_test.lua`, `tests/compat_test.lua`.
- Modified `GroupCompass/GroupCompass.toc`, `GroupCompass/Core.lua`,
  `GroupCompass/Maps.lua`, `tests/core_test.lua`, `tests/maps_test.lua`,
  `scripts/check_structure.py`, `README.md`, `docs/FEASIBILITY.md`,
  `docs/TESTING.md`, and this checkpoint.
- Generated ignored `dist/GroupCompass-0.3.0.zip`. Earlier archives, parent-folder
  copies, unrelated files, and installed game files were preserved. No dependencies
  added, staging, commit, or push performed.

Checks:

- New Classic startup test initially failed against 0.2.0 because the manifest
  lacked 11509. It now executes all TOC Lua files with Classic-style globals and
  verifies startup notice, slash registration, demo, and status for build 70003.
- `python scripts/run_tests.py`: passed all seven Lua 5.1 suites. Coverage includes
  Classic API absence, legacy/modern metadata, native radius priority, all six
  Classic zoom levels in both modes, probe restoration/cache/reentry, and the
  existing compass/map/projection/tracking regressions.
- `python scripts/check_structure.py`: passed both interfaces, full load order,
  runtime paths, XML template declaration and absence of orphan runtime files.
- `python scripts/build_zip.py`: passed; 0.3.0 archive integrity, exact paths,
  and byte-for-byte runtime source agreement verified.
- Git status/diff review: files remain untracked, so tracked diff commands cannot
  assess the changes. Changed source was reviewed directly. Native client startup
  and rendering are not verified by the API doubles or XML syntax check.

Next required verification: Tony must fully exit WoW, install the 0.3.0 archive
over the existing GroupCompass addon folder in the active Classic installation,
restart, and check for `Group Compass 0.3.0 loaded` in chat. Run `/gcompass demo`
and `/gcompass status`. If no loaded notice appears, capture the addon loader
information using the commands in README plus any Lua error text. Then complete
the live tests with a grouped player. Neither Classic live party functionality
nor Forever compatibility is declared verified at this checkpoint.

## Current checkpoint: map/minimap integration, version 0.2.0

Implemented numbered, matching-color compass labels, custom world-map party pins,
and custom minimap party/raid badges. World-map names appear on hover; minimap
tooltips also report horizontal distance and clamped edge status. Minimap placement
uses the current view radius, map size, rotation setting, and player facing.
An inset keeps square badge corners within the default round minimap.

World-map sampling is independent of world coordinates/facing and uses normalized
positions for the displayed UI map, with its own data provider and virtual pin
template. Pins are reused and removed through Blizzard's map-canvas lifecycle.
No native dots or other addons' markers are removed. Native and custom markers
can overlap. Demo mode intentionally places no synthetic locations on real maps.
`off` clears our markers from all views. Shared combat/instance restrictions and
unavailable/offline handling remain in place.

Current checks:

- `python scripts/run_tests.py`: passed all five suites (core, direction, maps,
  projection, tracking), using Lua 5.1 and API doubles. Map tests include lazy
  loading, current-map selection, normalized bounds, nil/secret placeholders,
  pin reuse/removal, minimap rotation/zoom/edge geometry, hover preservation,
  map visibility, provider reattachment, and off/demo/roster cleanup.
- `python scripts/check_structure.py`: passed runtime files, TOC order, interface,
  XML syntax/template declaration, and orphan-file checks.
- `python scripts/build_zip.py`: passed; created `dist/GroupCompass-0.2.0.zip`.
  ZIP integrity, exact entry paths, and source-byte agreement verified. The
  previous 0.1.0 archive was preserved.
- Final Git status/diff inspection: project files remain untracked; no tracked
  diff exists. Runtime files were reviewed directly, including API callers,
  map-provider cleanup, template order, and unaffected compass behavior.
- Live Forever verification: not run. API doubles cannot validate native secret
  values, XML/mixin initialization, map rendering, phasing/floors, minimap addons,
  or client position availability. Custom world-map pins are party-only because
  the documented map-coordinate API does not promise raid-member support.

Files changed in this integration:

- Added `GroupCompass/Projection.lua`, `GroupCompass/Maps.lua`,
  `GroupCompass/Maps.xml`, `tests/projection_test.lua`, and `tests/maps_test.lua`.
- Modified `GroupCompass/Tracking.lua`, `GroupCompass/Core.lua`,
  `GroupCompass/GroupCompass.toc`, `tests/core_test.lua`, `tests/tracking_test.lua`,
  `scripts/check_structure.py`, `README.md`, `docs/FEASIBILITY.md`,
  `docs/TESTING.md`, and this checkpoint.
- Generated ignored `dist/GroupCompass-0.2.0.zip`. No dependencies were added.
  Parent-folder backups, the existing direction module/test, prior ZIP, build/test
  runners, and unrelated files were preserved. No staging, commit, or push occurred.

Next: install 0.2.0 and run the map/minimap section of TESTING.md, recording the
client build and `/gcompass status` output. Resolve client-specific failures before
calling this release verified. Crowded-group label/badge overlap and persistent
settings remain future work after client validation.

The records below describe the earlier prototype checkpoints.

## Completed

- Located public GitHub repository `Dax000ah/wow_addons` through the GitHub connector.
- Researched the Forever API surface and documented conditional feasibility.
- Created a dependency-free addon prototype, installation guide, Lua math tests,
  structure validator, and client test checklist.
- Kept runtime files together in the installable `GroupCompass` directory.
- Copied the starter files into Tony's successfully cloned `wow_addons-checkout`.
- Executed direction, tracking, and UI logic tests under Lua 5.1. Reproduced and
  fixed position sampling for offline members; they now count as unavailable.
- Added immediate roster/zone/combat event refresh, `/gcompass status`, and demo
  activation while hidden. Behind-member text preserves unavailable-member counts.
- Added local test tooling and an installable ZIP builder. Existing addon research
  identified MateCompass as a close advertised match; see README for source links.

## Repository state

Initial clone attempts from the sandbox failed to connect to GitHub. Tony then
successfully cloned the empty remote into `wow_addons-checkout`. Its origin is
`https://github.com/Dax000ah/wow_addons.git`. The checkout initially contained only
`.git`; starter files were copied without overwriting any existing files. The
original copies in the parent folder were preserved. Use this checkout for future
development; the parent copies are retained backups, not additional runtime files.
No staging, commits, or pushes were performed.

## Verification record

- `python scripts/check_structure.py`: passed; required files, interface number,
  TOC paths/load order, and absence of orphan addon Lua files validated.
- `python scripts/run_tests.py`: passed all three Lua 5.1 suites (direction,
  tracking, and core UI logic). The new offline test initially failed against the
  prototype and passed after the connection guard was added. Tests use API doubles;
  native WoW restrictions, opaque secret values, and UI rendering remain unverified.
- `python scripts/build_zip.py`: passed. Created `dist/GroupCompass-0.1.0.zip`
  containing exactly the TOC and three runtime Lua files under `GroupCompass/`.
  ZIP integrity, entry paths, and byte-for-byte source agreement passed.
- Forever startup/UI/API validation: not run; no live client was operated.
- Git inspection uses a command-scoped `safe.directory` for this exact checkout
  because the sandbox account differs from Tony's Windows account. No global Git
  configuration was changed. New starter files are untracked, so ordinary
  `git diff` has no tracked changes to display; their contents were reviewed directly.
- Manual source review: checked TOC load order, addon namespace, frame ownership,
  slash commands, marker clearing, coordinate-space checks, and scope boundaries.
  No duplicate runtime modules or unused placeholder folders were introduced.

## Files changed in the tested prototype follow-up

- Modified `.gitignore`, `GroupCompass/Tracking.lua`, `GroupCompass/Core.lua`,
  `scripts/check_structure.py`, `README.md`, `docs/TESTING.md`, and this status file.
- Created `requirements-dev.txt`, `scripts/run_tests.py`, `scripts/build_zip.py`,
  `tests/tracking_test.lua`, and `tests/core_test.lua`.
- Created ignored local test tooling in `.test-tools/` and the generated ZIP in
  `dist/`. Neither belongs in the game addon folder.
- Preserved the existing direction implementation/test, TOC, feasibility document,
  and original parent-folder copies. Git still reports the project files as
  untracked because the remote repository has no initial commit. `git diff --check`
  and `git diff --name-only` ran but contain no tracked changes to assess; direct
  source review and executed tests provide the verification for these files.

## Next steps in priority order

1. Install the ZIP and run the Forever checklist in TESTING.md. Record
   `/gcompass status` output. Coordinate availability and orientation are the main
   release gates. Lua regression suites now pass locally.
2. When Tony requests it, commit and push the starter files from this checkout.
3. After client validation, address label collisions and decide whether persistent
   settings and a richer compass UI are worthwhile. Do not promise instance or
   camera-relative support without new API evidence.

## November 4 — native launcher tooltip confirmed

Tony reloaded and confirmed that the cyan Group Compass icon inside Leatrix
shows Group Compass with left-click, right-click and drag help. This closes the
reported GC-224 tooltip failure; saved-drag and standalone/Forever gameplay gates
are not inferred from that confirmation. All 19 Lua 5.1 suites, structure check,
actual Forever TomTom launcher-library composition and git diff --check pass
again before the requested checkpoint. No provider or SavedVariables edits.

### November 4 install and final review

Installed 32 byte-for-byte source files into each exact GroupCompass directory
in Hardcore and Forever. The automatic review blocked directory clearing; used
a safer in-place copy with an exact filename-set check (no stale files, removals
or backups). No SavedVariables were written. Build ZIP integrity/source match
and git diff --check passed. Docs describe the same toggle and native limits.
Current feature is uncommitted; earlier milestone 71d25c9 is pushed.

Native update November 4: Tony reports seeing the marker. The saved-toggle UI and party-only exclusion checks still await confirmation; direct him to cyan left-click > Map markers, below Marker colors. Do not infer Forever/instance acceptance from this observation.
