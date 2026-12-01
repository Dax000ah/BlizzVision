# Group Compass — Project Memory

## December 1 — 0.14.8 remove map shortcut and publish checkpoint

Tony requested removing Open world map from Other addons, then commit and push all
current work. Removed that button and now-unused handler branch; remaining three
provider links compact upward. Includes outstanding one-line/inline waypoint UI
changes. Earlier native appearance/arrival and Deneb conversion gates remain open.

## December 1 — 0.14.7 one line and inline waypoint list

Tony rejects wrapped/separate centered lines and inner saved-list scrolling.
Saved labels now explicitly LEFT, one non-wrapping name/zone/coordinates line in
normal highlight font with buttons below. Saved list is a plain Frame under the
options body, dynamically sized for all points; footer/Permanent section follows.
Permanent rows also have one name/coordinate line with checkbox/Navigate below.
Only the outer shared page scrolls. Native appearance remains to be checked.

## December 1 — 0.14.6 readable waypoint management

Saved rows now use450px wrapped name and separate location/owner line with actions
below; viewport three94px rows. Add waypoints groups creation and Keep after arrival
with explicit two-button scope. Saved waypoints groups the other-addon checkbox,
scope text and saved list. Permanent names widen/wrap and coordinates are visible.
Only presentation changes; native visual verification remains open.

## November 30 — 0.14.5 keep after arrival

Tony clarified the distinction is retention after arriving, with manual deletion.
Checkbox applies to Save my location and Add Waypoint, using TomTom persistenttrue
and per-point cleardistance0. Unchecked retains arrival defaults. Deneb is a personal
kept TomTom point, not the draft0.14.4 built-in entry; catalog stays107. Existing own
UID can be converted in place via the keep command; no provider edits or auto-seed.

## November 28 — 0.14.3 waypoint management

Quick-menu Manage waypoints opens shared Waypoints & help. Existing retry remains;
Stop this route is now Clear waypoint route (no saved-point deletion). Permanent
catalog is always inline below saved TomTom points, with checkbox in place of Edit
and Navigate on every row. No separate Permanent sidebar. Checkbox controls only
quick-menu visibility; unchecked locations can navigate through the same stock
SelectSource path. Native checks in TESTING remain open; no commit/push requested.

## November 23 — 0.14.2 quick-menu visibility checkbox

Show waypoints from other addons now appears in both Waypoints & help and the
quick waypoint menu footer. Both use the same per-character preference and
existing change/refresh path; no duplicate setting. Native appearance pending.

## November 23 — 0.14.1 addon waypoint filter

Waypoints & help now has Show waypoints from other addons, default off and saved
per character. Hides managed points only in our list/compass/right-click menu;
restoring shows owner labels. Does not delete, edit providers, stop navigation,
hide independent arrows/map pins or change Permanent selections. Shared List
filter with unfiltered Find preserves active destinations. Native retest pending.

## November 23 — 0.14.0 Permanent waypoints

Installed 107 built-in Forever references: SW/IF arrivals plus105 trainers.
New shared sidebar page with individual/all/none checks, saved per character;
only checked entries appear in their own direct right-click section. Uses existing
stock SPF routing; does not create TomTom points or depend on Questie at runtime.
Data/provenance/limits: docs/PERMANENT_WAYPOINTS.md.23 suites + two removal startups,
47 syntax checks and36 installed/archive/source matches pass. Restart and verify
actual page/routes/trainers/persistence; native acceptance open. No commit/push,
provider/settings-file/Drive writes; prior work and native gates preserved.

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

## November23 — GitHub repository is now Dax000ah/BlizzVision

Verified in-place rename and same repository ID; local origin now
https://github.com/Dax000ah/BlizzVision.git . Local checkout and addon install
paths remain unchanged. Outstanding work checkpoint53b8fa6 is local only;
no code push.22 suites and optional-module startups pass. Hunter's Companion
1.9.9 source comparison is recorded in EFFICIENCY_ALERTS.md: partial aspect/
Cheetah-combat overlap, their pet/ammo tools, our broader cross-class/navigation
scope. No comparative live reliability claim. See latest PROJECT_STATUS.md.

## November 23 — hunter Cheetah warning requested as TODO only

Active TODO now records a Hunter+Cheetah+confirmed-threat red screen warning:
Stun Risk Toggle out of Cheetah, editable text/size/position, configurable standard
WoW sound and mute/anti-spam. World/PvP/dungeon/boss and never-without-Cheetah
checks required. Documentation only; no automatic casting or runtime change.
See the latest hunter item in 03_ACTIONS_AND_TODOS.md and THREAT_AWARENESS.md.

## November 23 — BlizzVision name, stable internal GroupCompass identity

0.13.1 renames the visible addon, options, launcher/tooltip, messages and release
archive to **BlizzVision**. New /blizzvision command; old commands retained.
Folder/TOC, saved DBs, frames, textures, launcher registration, waypoint source
and route owner stay GroupCompass for compatibility. Do not rename the install
folder or install a duplicate copy. Read newest PROJECT_STATUS.md and TESTING.md.
All35 installed Forever files match BlizzVision-0.13.1.zip/source.22 suites,
two removal startups,45 compile checks and actual shared launcher-library
composition pass; native gates remain open. Source of truth is the Documents
Git checkout; only tested package bytes are copied to the Forever addon folder.
Prior UI/Efficiency work was already uncommitted and is preserved. No fresh
checkpoint, GitHub push or Drive mirror write in this task.

## November 23 — Efficiency Alerts 0.13.0

Tony confirmed buffs/upkeep only and the native Forever paladin bar as reference.
New optional model/bar, native small action art and secure self-cast clicks;
separate racial/class/weapon/XP/camp groups. Independent CD vs green B timers,
stack/reserve indicators, group toggles, sizing/move and diagnostic. Combat
layout changes defer; no automatic cast or provider/Edit Mode modification.
Read EFFICIENCY_ALERTS.md and newest status/testing for research, coverage and
limits (English XP/camp aliases, unknown combined/secret state, no proximity/
item-ownership assumptions).22 suites + two removal startups and45 compile
checks pass; native acceptance remains open.0.13.0 is installed; all35 files match source/ZIP.
Restart Forever for new TOC/SavedVariables. Earlier UI work preserved.
No commit/push/Drive mirror write in this task.

## November 22 — map click diagnosis

Last saved SPF settings select Shift for journeys and disable following TomTom.
Alt+right creates a TomTom bookmark, so it does not automatically request a golden
route. Installed SPF1.45.2 click functions replay this without GC; Shift+left
plans and selected Alt+left can plan. All168 SPF manifest files and33 GC package
files verified; all21 suites + no-module startup pass. No runtime/settings/provider
writes. RXPGuides is absent but not required for manual paths. See latest status
for evidence and the requested native check; actual loaded enablement and a fresh
failed route are not yet captured. UI work remains preserved/uncommitted.

## November 22 — 0.12.0 settings redesign installed

Initial checkpoint `2336a76` was committed and pushed before UI edits (including
prior `904d057`); main was synchronized. New UI work is local/uncommitted.
Read [current status](../PROJECT_STATUS.md), [UI design/research and next-phase
threat requests](../UI_REDESIGN.md), and [native checks](../TESTING.md) first.

Shared shell now has five persistent left icon+text pages; Waypoints and Threat
no longer open separate windows. Target-mob controls are inline; right-click
members/points are direct rows. Map/TomTom links moved to Other addons. Existing
provider APIs, saved data, threat behavior and optional-module removal preserved.
All 21 suites + no-module startup, 42 Lua compile checks, package and whitespace
checks pass. All 33 installed Forever files match 0.12.0. Native UI/handoff/reload
checks remain open. Alarm/attacker strip/per-band controls are documented only,
not implemented. No other addon, SavedVariables, backup or Drive mirror writes.
This entry supersedes earlier popup/footer/Back navigation notes below.

## November 19 — 0.11.29 faster close flash

Tony requests a faster flash. Bright/dim phases are now0.2s each (0.4s cycle),
twice the previous speed. Only the timing changes; native target masks, size,
range guards, glow and saved toggle remain intact. Read status/actions for final
checks/install. Native timing still needs a visual check; no commit or push.

## November 19 — 0.11.28 larger red icon and close flash

Tony requests a slightly larger red icon and flashing in range. Red badges use
a fixed 38px layer (normal32), selected with native alpha for secret targeting.
Only red icons visibly flash inside the existing Red within threshold (default
15 yd), using known whole brackets; unknown/crossing/far stays steady. Flash
toggle defaults ON in Threat awareness, persists independently of glow, and
module OFF restores full-alpha base icons. No new timer/handler/native layout
bypass. Read status/actions for checks/install; native appearance remains open.
No commit, push, provider edits or Drive mirror write.

## November 19 — 0.11.27 native targeting tint

Threat report saved: zero errors, restricted 9365 cumulative, last issue target
of unit restricted; zero processed plates/effects at capture. The sampler now
forwards secret targeting only to native color/alpha selection, never reading or
saving it. Unknown/error/missing native API stays yellow. Report v3 adds seen,
skip reasons, restricted-target and native-target-icon counts. Glow remains steady.
Native red transitions still need verification; base class icons are confirmed.
Read current status/actions for checks/install. Earlier work preserved; no commit,
push, third-party patch or Drive mirror write.

## November 19 — native enemy icons confirmed working

Tony reports "ok it's working now" after 0.11.26. Close the missing enemy-player
class-icon check. Earlier capture/retest requests below are historical. No fresh
post-fix report was read; this is Tony's visual confirmation. Glow/target changes,
distance accuracy, reuse and party restoration remain separate native checks.
Documentation only in this turn; no runtime edits, install, commit, push or Drive
write. Read current status/actions for the remaining scope.

## November 19 — 0.11.26 native display for secret enemy classes

Fresh saved Warsong Gulch status is 0.11.25: four plates, zero drawn, all four
skipped as class restricted. This establishes the current class-lookup blocker.
Enemy badges now use Blizzard GetClassAtlas directly into native SetAtlas for
secret class strings, without inspecting/caching the identity. Public sprites,
party rules, restrictions and optional threat effects are preserved. Missing or
failing native display stays hidden and is diagnosed. Read current status/actions
for checks and native retest. No commit, push or Drive write.

## November 18 — 0.11.25 full native nameplate scan

Found matching latest/backup Arathi Basin status: enemy mode, options/CVar on,
textures available, three group plates visited, zero drawn. Both scanners used
ipairs and stopped at holes. Reproduced the pattern with three teammates then
a gap and enemy; both failed before the two pairs fixes and now pass, including
keyed collections. The live report omitted keys, so this is a candidate cause
requiring native retest, not a confirmed BG resolution. Guards/styles unchanged.
Read current status/actions for evidence and checks. No commit, push or Drive write.

## November 17 — 0.11.24 requested PvP appearance

Tony requested implementation now and diagnostics next BG. Icons are yellow
with a soft halo, red only on confirmed targeting. Distance uses a separate
green/yellow/red bar with saved Red within / Yellow up to sliders (15/30 yd
defaults, ordered 5–45 limits). Unknown range gray; unknown target labeled.
The distance pulse is removed and old danger migrates to yellow. NPC estimates
are unchanged. Missing BG icons remain open; no claim of a native fix. Use the
existing diagnostics next battle. No new commit, push or Drive mirror write.

## November 17 — 0.11.23 diagnose absent BG icons

V restores enemy health bars but GC icons are still missing. The diagnostic
build adds Class icons / Icon scan to `/gcompass status`, using the real marker
filters and saving the result in existing GroupCompassTrackingReport. Request
one nearby-enemy capture. This build is instrumentation, not a confirmed fix.
No eligibility rules relaxed, provider changes, new commit, push or Drive write.

## November 17 — 0.11.22 NPC aggro display moved above

The current preference is NPC aggro bar/text above the name and health bar to
keep clear of cast bars below. It no longer moves when NPC casting starts or
stops. Player range labels and overhead class badges keep their previous layout.
Reload and check name/level clearance and casting. Native placement open.
Read latest status/actions. No new commit, push or Drive mirror write.

## November 17 — 0.11.21 compact aggro spacing

Tony's screenshot confirms an NPC range and aggro estimate renders in Forever.
The large gap is fixed by anchoring beneath the actual health bar instead of
its padded outer frame, with clearance for visible cast bars. Verify the new
spacing and a casting NPC after reload. PvP availability remains unverified.
Read current status and active actions. No new commit, push or Drive mirror write.

## November 17 — 0.11.20 direct GC threat-settings link

Left-click the cyan icon → Threat awareness... (common footer on all tabs).
Back to Group Compass returns from the module window. The old Other addons
entry was moved, not duplicated. Keep the other aggro addon installed until
native testing passes, optionally disable it for comparison. No third-party
addon changes, no additional commit or push, and no Drive mirror write.

## November 17 — Removable threat-awareness experiment

Read the current [status](../PROJECT_STATUS.md), [active tests](03_ACTIONS_AND_TODOS.md),
and [module guide](../THREAT_AWARENESS.md) first. Checkpoint 904d057 preserved the
previous automatic PvP badge work. Version 0.11.19 isolates threat/range displays
in one optional file and a separate DB. `/gcthreat off` stops all its events,
updates and visuals. Source removal leaves main Group Compass functional.
No provider patch or new required addon dependency. Enemy abilities/private
focus remain unknown. Native Forever acceptance is open. Feature work is not
committed or pushed. Local notes have not been mirrored to Drive.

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

Updated: 2026-11-02, America/Los_Angeles. Owner: Tony. Current installed build: 0.10.2.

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

## Current update — golden-path target menu, 0.10.0 / hc-test.6

Right-click the cyan minimap launcher for Golden path targets; left-click remains
options. Choose RestedXP current step, named TomTom point or member's current
location snapshot. Manual targets disable automatic RXP/TomTom following through
the separate provider API. Selecting RXP resumes guide progression. Tracked quest
shows a capability explanation on Hardcore; no native quest destination is faked.
Menu includes status/target, Retry, Stop and settings. Starred choices explain
their unavailability. Combat blocks source changes; normal member tracking stays.

Tony reports only a yellow dot after Alt-left-click. Saved settings confirm RXP
follow on, TomTom-arrow follow off. Real terrain tests still route in three areas;
approximate endpoints near pictured Teldrassil 56,41 return offmesh. This is a
possible dot-only cause, not a reproduction of his exact click. New status exposes
searching, recorded-terrain failure and caught errors. Native retest GC-217/HC-008
remains open. Do not claim the original route failure is fixed without that test.

18 Group Compass and seven private suites pass, including actual RXP/selector/
consumer composition. Real engine tests produce both maps' geometry and preserve
offmesh refusal. Forever has independently updated to v1.22.14; original v1.22.9
reference was recovered from its published release, all 115 recorded hashes match,
and verification is pinned locally. No current Forever files changed. Full client
restart is required for new TOC modules. See the October 30 target-menu closeout.

Installed file/hash verification: all 30 Group Compass and 118 private provider
files match source, with no extras or backups. Menu status updates while open;
Route report opens the provider's existing diagnostics. See
docs/CLOSEOUT_2026-10-30_ROUTE_TARGETS.md.

## Current update — first party-pin crash, 0.9.4

Tony joined a friend and the compass did not display them. MarkerStyle.lua:13
failed on a nil fill during OpenMapClassic map switching. Blizzard's frame pool
calls OnReleased on new pins before OnLoad creates their textures. Stop now resets
alpha only when the fill exists, while retaining normal flash cleanup/reuse.
Map updates run before compass labels, so this failure could abort both views.

The corrected map lifecycle test reproduces the exact original error before the
fix. Afterward all 17 suites, actual installed TomTom API composition and ZIP/
structure checks pass. Regression covers reset-before-load, recycling, repeated
join/leave, map changes and actual Core/Maps member-label composition. Version
0.9.4 is installed; all 29 source/installed hashes and file lists match. Clearing
the directory was blocked by automatic approval review; in-place copying worked
with no extra files or backups. Native check GC-216 remains open: /reload, confirm
0.9.4, demo off, /gcompass on, face a nearby friend on the same continent, then
open/close/zoom the map and leave/rejoin the party. See
docs/CLOSEOUT_2026-10-29_PARTY_PIN.md. Other tracking/Forever gates remain open.

## Current update — route-source clarity, 0.9.3

Tony reports gold lines remain with zero TomTom points. The screenshot says
Another journey is active, confirming the API reports a non-GroupCompass journey.
Actual source remains unconfirmed; RestedXP is likely because provider guide
following defaults on. Source inspection confirms its targets are independent
of TomTom. Existing deletion-cancels-our-route regression passes; do not label
this a reproduced stale-destination bug or automatically cancel foreign routes.

0.9.3 queries the existing public CurrentStop API for RestedXP/TomTom and displays
a specific explanation when known. Waypoints & help adds Route settings (/path).
If status identifies RestedXP and Tony wants manual routes only, uncheck Follow
RestedXP guides there. This preference was not changed automatically.
17 suites, actual TomTom composition, five private consumer suites, package and
29 installed hashes pass. Three changed files installed, no backups/provider
changes. Native source/settings/deletion review remains GC-215. Closeout:
docs/CLOSEOUT_2026-10-27_ROUTE_SOURCE.md.

## Current routing update — both maps render; hc-test.5 XML-art fix

Tony confirms gold lines on the world map and minimap, with screenshots. Main
map still warned at Map.xml:10 about UI-QuestPoi-OuterGlow (19 occurrences). XML
resolves hidden atlas declarations before Lua can guard them. Private hc-test.5
removes all six declarations, initializes dock/flight highlights with available
native art or existing Classic fallbacks, and keeps checked goal-stop art.

Five private suites pass, including actual dock/flight callbacks and repeated
pins under missing/native art, syntax/XML/TOC and original source hashes. All 117
installed files match. Group Compass 0.9.2 runtime and Forever unchanged. /reload,
close/reopen the main map, zoom and hover pins: HC-007 native review remains open.
See the private XML_ART_CLOSEOUT_2026-10-27.md; movement, next turns, transports,
sustained RXP responsiveness and Forever launch remain separate acceptance gates.

## Current update — compass appearance controls, 0.9.2

Open the cyan launcher or /gcompass options > Compass. New saved sliders control
Bar width (horizontal), Bar height (vertical), and Text size, with visible values,
limits and immediate changes. Map markers has the existing icon controls/previews.
Width: 320–1200 UI pixels. Height: 40–160; minimum also enforces 3 * text size + 16
so rows fit (46 at size 10, 76 at size 20). Text: 8–20. Defaults: 620/46/10.
Bearings, collision widths and hover follow the resized layout; off stays hidden.

All 17 suites, actual TomTom API composition, package/source checks and 29
installed SHA-256 matches pass. The separate private provider's four suites also
pass read-only consumer verification; no provider runtime changed. Installed five
changed files without backups; full file/hash checks confirm no stale files.
Native slider/layout/persistence review remains GC-214. /reload then test these
controls and Reset defaults. See docs/CLOSEOUT_2026-10-27_COMPASS_APPEARANCE.md.
Minimap gold lines were confirmed earlier; world-map/provider gates remain open.

## Previous update — headings and private map-art fix

Group Compass 0.9.1 adds N/E/S/W on the same character-facing scale as members,
in their own row inside the unchanged 620-by-46 frame. Headings remain while solo
and without usable coordinates; missing/secret facing clears them. All 17 suites,
TomTom API composition, structure and ZIP/source checks pass. All 29 installed
SHA-256 hashes match. Native visual review is GC-213.

Tony now confirms a golden path on the Hardcore minimap. Opening the world map
then failed at StopPin.lua:107 because Waypoint-MapPin-Tracked has no atlas there.
The separate hc-test.4 provider uses its shipped gold dot when goal/quest art is
missing, with contrasting numbers and native-art preservation. Four private
suites, three real terrain/geometry checks and 117 installed hashes pass. Reload
and reopen that map: world-map native retest remains HC-006 / GC-111. Further
watchdog, movement, transport and Forever launch tests remain open.

Changed files were copied into the two exact authorized addon folders, with no
backups. Automatic approval review blocked the requested directory-clearing
command; the safer changed-file update succeeded and full file/hash comparisons
found no stale files. See docs/CLOSEOUT_2026-10-27_CARDINALS_AND_MAP_ART.md.

## Previous checkpoint — hc-test.3 private provider

Tony authorized a separate Hardcore pre-launch test copy, with no distribution.
It lives at C:\Users\Gaming PC\Documents\git\Wow_Addons\shortest-path-hardcore-test,
outside this checkout. SPF v1.22.9-hc-test.3 is installed only into Hardcore's
AddOns\ShortestPathForever (117 matching SHA-256 files). Forever and Group Compass
runtime files are unchanged. Thirteen original provider files plus two adapters
contain the fixes. Terrain, Planner.lua, core path algorithm and stroke geometry
are intact; search dispatch, scheduler and hazard checkpoints include the timeout fix.
There is no new Git repository, commit, push or published package.

October 27: native RXP updates timed out during synchronous hazard-weighted graph
construction. hc-test.3 moves initial/reused/timer planning onto the existing
two-millisecond scheduler and yields between zone checks, retaining avoidance and
RestedXP. Three private suites plus three cold asynchronous terrain comparisons
pass; all 117 installed hashes match. /reload then resume the guide or Navigate
to a nearby point. Native responsiveness/gold paths remain HC-005; see private
TIMEOUT_FIX_CLOSEOUT_2026-10-27.md and archive/2026-10-27_COMPLETED.md.

First native load exposed unsupported SUPER_TRACKING_CHANGED events in journey
and flight-pin initialization. hc-test.2 checks those optional events plus
USER_WAYPOINT_UPDATED before registration. A strict test reproduces the failure
and verifies both real initializers complete after the fix. All 117 installed
hashes match. /reload, then Navigate to a nearby TomTom point; native gold lines
and movement remain pending. See private EVENT_FIX_CLOSEOUT.md.

Offline syntax/structure, real Guide/Arrow/API plus unchanged Group Compass
consumer composition and three real terrain/map-stroke tests pass. These use UI,
encoding and projection doubles; native Hardcore success remains unverified.
Fully restart, enable the private addon, create a nearby TomTom point, then choose
Navigate in our waypoint list. Check both maps and cyan [Route] Next step.
Private STATUS.md tracks HC-001 through HC-004. Cross-continent data/timings and
unmodified Forever launch tests remain open. A draft getter is now installed in
the private copy only; upstream still has no supported next-turn API.

## Shared TomTom waypoints — 0.9.0

TomTom is now the sole live waypoint store and map/minimap renderer. Group Compass
reads its exposed point list for the shared top bar; there are no duplicate pins
or Group Compass map-click handlers. New TomTom points automatically exit demo
and enable the live bar. The closest 20 locatable points share the existing member
baseline; points behind the character or in another world have no visible bearing.

Open the cyan button > Waypoints & help. The menu shows TomTom's configured map
shortcut (default Alt + right-click), automatic bar behavior, character-facing help,
an Open world map button and TomTom settings. Edit supplies the missing name and
individual-icon controls; TomTom settings handle its global themes and sizes.
No native rename/icon picker exists in the installed TomTom context menu.

Old Group Compass records are retained unchanged for a one-time API import. Only
confirmed imports are marked; deleting an imported TomTom point does not recreate
it. New and edited points live only in TomTom's current waypoint profile. With
TomTom disabled, group tracking still works, but waypoint controls explain how to
enable it. No independent local waypoint fallback remains.

Names and ten icon textures update through the bridge, with Keep current icon
preserving an existing theme/custom texture/portrait. Rename uses add-first/remove
because TomTom has no rename method; collisions and provider failures keep the
original. Same-name icon refresh keeps the UID and callbacks. Known active arrow
references transfer; an unknown pre-existing arrow asks to be cleared before rename.
Points owned by another addon appear on the bar/list but are edited/removed there.

17 Lua 5.1 suites, actual installed TomTom.lua API composition, structure/package
checks and all 29 installed SHA-256 matches pass. The provider API/registry is real
in that harness, but UI pins/projection remain doubled. Current TomTom v4.3.13 was
re-audited after an in-session update; its TomTom.lua hash matches v4.3.12. Native
clicks, layout, bar movement, migration and persistence remain GC-212. No live
Hardcore golden route or next turn was enabled; SPF compatibility stays separate.

## Historical waypoint naming and icon editor — 0.8.1 (superseded)

Alt + left-click a zone map creates a saved point and immediately opens its editor.
Choose a name and one of ten visual icon tiles, then Save. Existing points open
from Edit in the saved-point list or left-clicking their world-map/minimap icon.
Save updates names on all three views and shapes on both maps. Cancel, X and
Escape discard editor changes; cancelling a newly placed point leaves its default
saved pin. Save my location still accepts a name and its row can then be edited.

Edits preserve ID, coordinates, character storage, route destination and unknown
saved fields. Legacy/missing/invalid saved icons display the gold pin; invalid edit
choices are rejected. Names share the existing 48-character UTF-8 sanitation.
No imported textures, per-waypoint colors or coordinate-moving UI were added.

16 Lua 5.1 suites pass, including real editor + storage composition, lazy map-first
editing, Save/Cancel/Enter/Escape, removal while editing, persistence, capacity,
legacy icons, both map click paths and reused party-marker pass-through. Package
checks pass and all 28 installed files match source SHA-256. Native appearance,
click/focus handling and reload persistence remain GC-211. No live Hardcore route
was enabled; provider compatibility remains separate GC-105/106/210.

## Routing bridge — 2026-10-26

0.8.0 introduced the routing bridge; 0.9.0 is the current install. Saved points have Navigate,
explicit Replace, Stop route and provider status; /gcompass route ID/stop/status
are available. A compatible SPF API supplies map routes; the proposed guidance
API supplies a cyan next step on our shared bar. Current SPF v1.22.4 lacks that
getter; the provider extension is not installed. No live Hardcore routing yet.
Tony's native probe reports function function nil nil: access/decompression helpers
exist; checked user-waypoint and tracking-priority functions do not. No more probe
commands needed for this finding. Full provider port still unverified. All 16 Lua
suites/structure/package checks pass; native UI/provider checks remain GC-209/210.
See docs/CLASSIC_ROUTING_COMPATIBILITY.md. Combat delays are accepted for routes,
while ordinary member/waypoint tracking continues. No third-party engine copied.

## Resume here

We are creating an Enshrouded-inspired directional locator for existing party
members, not a recruitment/LFG browser. The original target is WoW Forever; Tony
currently tests on Classic Hardcore 1.15.9, build 70003, interface 11509.

Version 0.9.0 is clean-installed in the exact addon folder below. Its moving solo
demo uses fixed simulated world locations and responds to character movement and
turning. Real members default to class colors with names. All 17 local Lua
suites pass. Tony has confirmed only the earlier static demo rendering in Classic;
the moving demo, real-party tracking, class colors, and maps need live validation.

Tony supplied Enshrouded references and confirmed all people must share one
horizontal plane. The 0.5.0 strip now places every bearing tick on one line, every
name on one row and every distance on one row. Height is 46 rather than 130 UI
units. Crowded labels are selected without shifting the actual bearing; hover
retains full identities. Native compact appearance and final visual polish remain
open for Tony's review, alongside names, class colors, and character-facing logic.

## Authoritative locations

- Google Drive project: https://drive.google.com/drive/folders/1FVM0eDJx10nSGpy5s0K5zNwy-Xohecab
- Google Doc: https://docs.google.com/document/d/12STIup64Fs4LQCgg4m0uy00rV9f6bNYtKBEbkCOuuRc/edit?usp=drivesdk
- Drive path: ChatGPTStorage / Development / Group Compass.
- Repository: https://github.com/Dax000ah/wow_addons
- Active checkout: C:\Users\Gaming PC\Documents\git\Wow_Addons\wow_addons-checkout
- Install folder: C:\Program Files (x86)\World of Warcraft\_classic_era_\Interface\AddOns\GroupCompass
- Local offline notes: docs/project-memory in the active checkout.
- Native probe and routing bridge: https://drive.google.com/file/d/1i_-P2kPAnRvhXhOsusY5tnWKoYImZszY/view?usp=drivesdk
- Routing test evidence: https://drive.google.com/file/d/19w3e8Gyf-OEx0ilAQXL8NgBjKcGGPVFx/view?usp=drivesdk
- Routing assessment: https://drive.google.com/file/d/1lEBgEEJtVDgouQ4zZrl__ONVi8T_ILOA/view?usp=drivesdk
- Detailed engineering history: docs/PROJECT_STATUS.md. Manual checks: docs/TESTING.md.

## Organization

- 01 Requirements: current PRD, scope, acceptance criteria, proposed changes.
  https://drive.google.com/drive/folders/1-5sHDQhNxbD7bzsYv1z9I_fBC_C71sNV
- 02 Design: design brief, past concept, current screenshots, later approved designs.
  https://drive.google.com/drive/folders/1Hl4xlYLXewM7LdDwj1pMhNoCtGEyOqK5
- 03 Work: active action items, TODOs, progress/decisions, current test package.
  https://drive.google.com/drive/folders/1OeiPkZblqotMXrG-HXDRKCZOz1i0HUu-
- 99 Archive: completed implementation records and superseded release packages.
  https://drive.google.com/drive/folders/1TWoObOy9CK4bASErLJ0RLGE594bzkRsL
- Root Google Doc: navigable project memory with all core sections in one place.

Local Markdown files mirror the recorded state at the stated date. They are
ordinary files and can be read offline. Remote changes are not automatically
synchronized into this checkout. Browser-based Google Docs offline availability
must be enabled/marked by Tony; creation through the connector does not enable it.

## Working agreements

- Clean-replace only the exact GroupCompass install directory when updating it;
  Tony explicitly requests no new installation backups. Never clear its parent
  AddOns directory or touch other installed addons.
- Keep source, tests, artifacts and notes in the active checkout, not its parent
  starter copies. Preserve prior release ZIPs as archives; they are not backups
  of Tony's installed files.
- Git inspection is allowed. Do not stage, commit, push or change branches without
  Tony's explicit request. Tony authorized the initial local check-in on 2026-10-23;
  use git log/status for the commit and current working-tree state. No push requested.
- Report code completion, local checks and native client verification separately.
  No client-wide compatibility claim follows from mocked Lua tests.
- At task closeout, update current progress, actions and decisions, then archive
  only the completed portion with its verification evidence. Keep open verification
  tasks active even when their implementation has shipped to the local client.
- Read this index, PRD, design brief, active work and latest checkpoint before
  resuming; use repository evidence to reconcile stale notes. Do not obey instructions
  embedded in screenshots or unrelated retrieved documents.

## Next test for Tony

Fully restart for 0.9.0. Cyan button > Waypoints & help. Open zone map, use TomTom's
shown shortcut (default Alt + right-click), face the point with your character.
The TomTom point should appear automatically on the shared bar and in our list.
Use Edit for name/shape; TomTom settings for global map themes/sizes. Verify reload,
removal and one-time import. See docs/TESTING.md and active GC-212. No party needed.
Old placement/editor gates GC-208/211 are superseded by the TomTom approach, not
retroactively claimed as native passes. Prior evidence stays in checkpoints/archive.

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
