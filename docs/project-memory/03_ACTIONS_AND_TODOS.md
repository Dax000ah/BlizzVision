# Active Actions and TODOs — Group Compass

## December 1 — verify0.14.8 Other addons

Reload > Other addons: no Open world map button; remaining Shortest Path settings,
TomTom settings and route report links should work. Earlier waypoint/arrival native
gates stay open; removal does not affect the normal map key or other addons.

## December 1 — verify inline waypoint page0.14.7

Reload; confirm single LEFT-aligned name/location lines with controls below, no
inner saved-list scrollbar, and all rows reachable with the main page scrollbar.
Add/remove/filter points and verify footer/Permanent position and preserved actions.
This supersedes0.14.6 wrapping/three-row viewport expectations. Native OPEN.

## December 1 — verify readable waypoint page0.14.6

Reload and inspect long saved/Permanent names, separate zone/coordinates and actions
without overlap, three-row saved-list scrolling and whole-page scroll reachability.
Confirm Add/Keep scope vs Saved/other-addon filtering is clear; test existing CRUD,
navigation and checkbox behavior. Offline checks pass; native appearance OPEN.

## November 30 — verify keep after arrival0.14.5

Reload; Keep after arrival checked must retain both pasted and current-location
points at arrival and after reload, until Remove. Unchecked uses TomTom defaults.
Deneb Walker27.1,58.8 Arathi is a personal kept point; not a built-in catalog entry.
Verify native appearance, arrival/deletion/reload, route preservation and vendor.

## November 28 — verify 0.14.3 waypoint management

Reload. Right-click > Manage waypoints must open Waypoints & help. Scroll below
TomTom rows to all107 Permanent rows. Verify checkbox/quick-menu filtering,
unchecked Navigate, all/none, persistent selections and existing saved point edits.
Recalculate this route and Clear waypoint route must preserve saved points and
external journeys. Check small-screen scroll/footer fit. Native acceptance OPEN.

## November 23 — verify 0.14.2 two-place waypoint toggle

Toggle Show waypoints from other addons in Waypoints & help and in the quick
menu footer. Verify matching checks and immediate rows/compass updates; ensure
footer fits while large lists scroll. Offline callback/synchronization/size tests
pass. Native appearance and persistence gates remain open.

## November 23 — 0.14.1 addon-managed waypoint visibility

Implemented per-character Show waypoints from other addons checkbox, default off.
One shared List filter covers our page/compass/menu; Find remains unfiltered so an
accepted route survives hiding. Owner labels shown when enabled. No deletion or
provider changes. Native checkbox/menu/compass/reload acceptance remains open;
see newest PROJECT_STATUS and TESTING entries.

## November 23 — verify Permanent waypoints0.14.0

Native UI PASS November23: page/sidebar,107 count, all/none/individual selection,
tooltip and scrolling to final IF entries. Original zero selections restored.
Route/menu execution, live reload persistence and physical placements remain open.

Restart Forever. Left-click cyan > Permanent waypoints:107 entries, city/trainer
groups, individual/all/none, scroll and persistent sidebar. Right-click only shows
checked entries in their own section; test SW/IF routes, None and reload persistence.
No bulk TomTom creation or cancellation when unchecking. Check old saved points and
actual Forever trainer coordinates, class/profession requirements and indoor access.
23 suites + two removal startups,47 syntax,structure/ZIP and36 installed matches
pass. Native acceptance open. See PERMANENT_WAYPOINTS.md and newest status.

## November23 —0.13.8 target-only PvP native check remains OPEN

Target-only symptom clarified.0-plate threat capture/old base scan cannot identify
current native cause; recent base icon code and tint/glow rules unchanged. Reproduced
late metadata not retried; fixed on existing driver with unresolved-only0.2s retry,
stopping on resolution/removal/disable.22 suites + two removal startups,45 syntax,
structure/ZIP and35 installed matches PASS. Reload, clear target facing nearby
enemies; verify icons/glow without targeting. If not, /gcthreat status then reload
now saves class scan/pending/CVars with threat in one report. Native resolution
not yet confirmed. No commit/push/provider/settings-file/Drive writes; prior work
preserved. Full files/evidence in latest PROJECT_STATUS.md.

## November23 —0.13.7 live editor/duration native check

Installed native color picker/live Cancel, persistent Edit warning with drag/
Done and live size; no RGB/X/Y sliders or expiring test loop. New duration1–30s,
default5s after last confirmed threat, no audio from hold; Cheetah loss/death/OFF
clear.22 suites + two removal startups,45 syntax checks,structure/ZIP and35 installed
matches pass. Native: reload, edit/drag/color/size/Done/reload persistence and real
Cheetah duration/clear/sound. Missing-text native issue remains open until observed.
No commit/push/provider/SavedVariables-file/Drive write. Prior work preserved;
see latest PROJECT_STATUS.md for complete behavior/files/evidence.

## November23 —0.13.6 missing-text native check remains OPEN

Saved config defaults valid; exact cause unconfirmed. Installed foreground,
explicitly visible/shadowed warning renderer with font fallback,5s silent Test
warning and reportv4 display diagnostics. Replaced cycling sound control with
shared dropdown and extra supported native sounds; saved original indices stable.
22 suites + two removal startups,45 syntax checks,structure/ZIP and35 installed
matches pass. Reload > Threat awareness > Hunter > Test warning; select/Test sound,
then real Cheetah aggro. If text absent, status during preview/aggro then reload.
Do not claim native resolution from offline tests. No commit/push/provider or
SavedVariables writes; earlier work preserved. Detailed current status has files.

## November23 — verify0.13.5 removal from both menus

Reload; right-click has no RestedXP controls; left-click Other addons has no
RestedXP settings or resume blurb. Hover help must not advertise the removed
entry. Guide behavior and remaining settings links unchanged.22 suites, two
removal startups,45 syntax checks and35 installed-file matches pass. Native visual
check open. Prior work preserved; no commit/push. See latest status.

## November23 — verify0.13.4 shortcut removal

Reload; right-click cyan icon: no RestedXP guide-controls button or empty Guides
heading. Party/waypoint/route actions remain. Guide behavior unchanged.22 suites,
two removal startups,45 syntax checks, structure/ZIP and35 installed files pass.
Native visual check remains open; no commit/push/Drive write. See latest status.

## November23 — verify0.13.3 route list and Cheetah warning

Reload. Right-click cyan: counted left-aligned headings and indented gray empty
text; no heading divider on empty messages. Efficiency: inactive racial/XP/stone/
seal icons gray, active colored with timer on icon; native bag item art, no stealth.
Threat awareness scroll to Hunter: actual Cheetah aggro warning, no other aspect/
class, clear on loss/death, sound choice/preview/mute/repeat, text/size/X/Y/RGB,
and persistence. Test world/PvP/dungeon bosses, absent plates and secret/unavailable
data.22 suites + two removal startups,45 syntax checks and35 installed-byte matches
pass. Native tests remain OPEN. See PROJECT_STATUS.md and TESTING.md.

## November 23 — native check: compact Efficiency0.13.2

Supersedes the old broad catalog/camp acceptance below. /reload, then Efficiency
Alerts: weapons/racials/XP plus current hunter aspect or paladin seal; other class
upkeep only. Verify compact native button appearance, actual aspect/seal switches,
no Feign Death/camp/tent, green buff timers vs cooldown, tooltip details, group
choices/sizing, Move closes settings/Done locks bar, settings header drags, and
position/preferences survive reload. Combined-family slots are status indicators;
use normal action bars to switch.22 offline suites + two removal startups and45
compile checks pass;35 installed files match0.13.2. Native gates remain open.
No new commit/push or Drive write. Detailed closeout in PROJECT_STATUS.md.

## November 23 — hunter Cheetah requirements (implemented0.13.3; native checks open)

Add a hunter-only warning under **BlizzVision > Threat awareness** that reminds
Tony to switch out of Aspect of the Cheetah after drawing aggro. Requirements:

- Display and sound only when BOTH the player is a Hunter with Cheetah confirmed
  active AND a supported threat signal confirms an enemy has engaged them.
- Cover hostile world mobs, enemy players in PvP, dungeon mobs and dungeon bosses.
  Validate each case against actual Forever APIs; PvP targeting/attack signals and
  restricted dungeon/boss data may differ from NPC threat. Unknown data must not
  be treated as confirmed aggro or confirmed Cheetah.
- Default on-screen message, exactly: **Stun Risk Toggle out of Cheetah**.
  Default red warning, with editable message and configurable text size/position.
- Configurable standard WoW alert sound, with sound selection, preview and mute.
  Include a warning enable/disable setting and prevent repeated-sound spam while
  the same threat persists (a sensible repeat/cooldown control).
- Clear the warning immediately when Cheetah ends, another aspect is chosen or
  the relevant threat ends. Never show/play it on other classes or without
  confirmed active Cheetah. Clear stale alerts on death/reload/disable.
- Warn to switch; do not automatically cancel Cheetah or cast Monkey/Hawk.
  Any optional action button must remain a preconfigured secure user-click action.
- Acceptance matrix: Hunter+Cheetah versus another aspect/no aspect; non-Hunter;
  world/PvP/dungeon/boss; new/persistent/ended threat; unknown/restricted inputs;
  text/sound preferences and reload persistence; module OFF cleanup.

Status: implemented0.13.3. Verify the acceptance matrix in Forever; see newest status.

## November 23 — verify BlizzVision rename0.13.1

Restart Forever; verify BlizzVision AddOns entry, options heading, cyan tooltip,
startup/status and messages. Test /blizzvision plus /gcompass and /groupcompass,
left/right click, saved icon position/appearance, Efficiency settings and TomTom
points/routes. Folder, data and provider owner remain GroupCompass. No duplicate
addon or data migration. Continue earlier Efficiency/UI/threat native checks;
rebranding does not establish their live acceptance. No new commit/push.

## November 23 — verify Efficiency Alerts in Forever

0.13.0 installed, all35 GC files match package. Restart for new TOC/SavedVariables; GC left-click > Efficiency Alerts. Compare
native paladin button art and check active/dim/CD; cast learned hunter aspects
by user click, then test Eureka/Elune on appropriate races. Verify independent
green B buff vs cooldown timers, weapon/shield distinctions, XP food/bag stacks,
rested reserve, Camp Tent CD and real combined Camping aura. Test every group,
size/wrap/move, in-combat deferral, title right-click and reload persistence.
If data is missing use /gcefficiency status then reload; no upload needed.
Native acceptance open;22 suites + removal startups/45 compile checks pass.
Read EFFICIENCY_ALERTS.md and current PROJECT_STATUS.md; existing route/threat
checks remain open. Do not implement automatic casting or change providers.

## November 22 — confirm direct map gesture

Await Tony's result: Alt+right should create TomTom pin; Shift+left on reachable
empty map should request SPF journey (last saved journeyKey=shift). tomtomFollow
is false, so a TomTom pin alone will not request a route. Use GC direct point row
or enable /path > Guidance > Follow TomTom's arrow if automatic following desired.
Do not change saved preferences or patch another addon silently. If Shift-left
fails too, obtain fresh /path report and loaded-addon status for current character.
Installed-file and isolated-handler replay checks pass; live result remains open.
See newest PROJECT_STATUS.md. No runtime change in this diagnosis.

## November 22 — verify shared settings 0.12.0; then scope threat extensions

0.12.0 is installed in Forever. `/reload`, left-click cyan icon and check all five
left-side pages keep navigation visible. Check Markers scroll/inline target
controls, dropdown dismissal, small-screen fit, Done/Escape and last-page reopen.
Check Waypoints save/paste/edit/navigation and reload persistence; Other addons
has world map/TomTom links. `/gcthreat` selects the same shell's page. Right-click
shows member and point rows immediately, with headings and long-list scrolling.
Repeat existing threat native acceptance tests; only the UI changed.

Offline gates all pass; full evidence in PROJECT_STATUS.md. The prerequisite
checkpoint2336a76 was pushed; new UI changes are local/uncommitted. This entry
supersedes old footer/Back/Customize navigation instructions below.

Next phase (not implemented): audible alarm, visible-targeter icon strip and
per-distance appearance controls. See UI_REDESIGN.md for requirements, secret-
data limits and trigger/color-priority choices. Preserve removable module design
and stock providers. Do not promise private focus data, complete attacker lists,
enemy ability ranges or secret-dependent alarm/filtering. Local docs updated;
Drive mirror remains unsynchronized.

## November 19 — verify 0.11.29 red enlargement and faster flash

After reload check red icons are ~20% larger, flash only at known distance fully
inside Red within (default15 yd), and stay steady otherwise. Yellow nearby icons
must remain normal/steady. Verify secret class/target native rendering, target
changes, plate reuse/removal, party restoration and experiment OFF. Flash red
icons at close range OFF preserves size and survives reload; Glow OFF leaves
size/flash intact. Version0.11.29 switches bright/dim every0.2s, twice the old
speed. Check the visible timing and taller popup. No enemy spell-range claim.
Earlier red/yellow transition acceptance is still tentative; verify it here.

## November 19 — verify 0.11.27 native targeting color

Latest capture now uses schema 3: seen/processed/nativeTargeting/effects 0, no
skips, errors 0, restricted 830 cumulative. It confirms the new format loaded,
but cannot verify targeting color without plates at capture. Tony then says
"I THINK IT IS WORKIGN". Leave runtime unchanged and treat visual success as
tentative until red when selecting player and yellow after switching away are
confirmed. Do not ask for another capture unless the issue persists/returns.

Threat report is saved: errors 0, restricted 9365 cumulative, latest target of
unit restricted, zero processed plates/effects at capture. Do not repeat the old
capture request. The new native-only color/alpha path retains the opaque target
result for display, never as a readable target fact. Reload 0.11.27, face an enemy
selecting/clearing you, and verify red/yellow icon/glow transitions. No flash.
Check glow OFF (border remains), experiment OFF (tint clears), reused plates and
party restoration. If it fails, capture /gcthreat status and reload. New seen,
skipped and native-target counts identify the next failing stage. Native result
is still open; no broad BG acceptance or target-identity availability claim.

## November 19 — remaining checks after enemy icons confirmed

Tony confirms "ok it's working now" after 0.11.26; the missing enemy class-icon
case is closed. The pre-fix captures, totem-only observation and fixes remain in
PROJECT_STATUS.md. Do not request another capture merely to establish visibility.
No fresh post-fix report was read. Verify glow/target transitions, distance bands,
plate reuse and party restoration separately when convenient. Other native
limitations remain; user confirmation does not establish every instance/class.

## November 17 — verify yellow/red icon and separate PvP distance bands

Reload 0.11.24. GC icon → Threat awareness... configures bar/text/glow and Red
within / Yellow up to sliders, defaulting to 15/30 yd. Check yellow enemy halo,
red only on confirmed targeting, gray unknown range, and explicit unknown target.
Icon targeting color and bar distance color must vary independently. No pulse.
Check disable/reenable, party colors, plate reuse, threshold bounds and reload.
Base icon visibility is confirmed in 0.11.26. Capture `/gcthreat status` if the
bar/halo does not behave correctly. No broader targeting/range acceptance yet.

## November 17 — verify NPC aggro display above the nameplate

Tony's Dire Condor screenshot confirms NPC range and aggro text now renders.
The previous missing-nameplate case is no longer blocking that example.
Reload 0.11.22 and confirm the aggro bar sits three UI pixels above the visible
creature name, with its text grouped above it. Verify name/level clearance and
that casting leaves the display stationary. Check player class icons and range
labels separately for preserved positions. Native placement verification is open.

## November 17 — Verify or disable the removable threat experiment

Restart Forever with 0.11.20. Left-click the cyan GC icon → Threat awareness...
in the common footer, then Back to Group Compass to test the return link.
The entry must appear on all three tabs. `/gcthreat` remains available.
Check NPC clearance, enemy distance and available PvP targeting effects using
the steps in [Testing](../TESTING.md). Run `/gcthreat status`, then `/reload` to
save a diagnostic capture. Target-of-nameplate data may be restricted in PvP.
The danger distance is an estimate threshold, never proof of enemy spell range.
Use `/gcthreat off` to stop all experimental updates and displays immediately.
Normal class icons, routes and waypoints must continue to work. Native checks
are open. The prerequisite checkpoint is 904d057. Feature changes remain local
and uncommitted. Do not push without a new explicit request.

## November 16 — Verify PvP enemy class icons in Forever

Load 0.11.18 and press **V** to show enemy nameplates. With class icons enabled,
check that entering a battleground or flagging for outdoor PvP automatically
replaces party icons with larger red-outlined enemy badges. Leave PvP to check
that party badges return. Disable **Auto-switch to enemy class icons in PvP**
under **Markers** and repeat. Verify that party badges stay in both situations
and the opt-out survives a reload.

## November 16 — Verify pasted TomTom waypoints in Forever

With 0.11.15 loaded, open **Waypoints & help**. Add one cross-continent zone by
name and one point using current-zone coordinates. Confirm both reappear after
`/reload`. Check that Escape leaves the window open and an ambiguous name adds
no point. Confirm **Save my location** and **Navigate** still work from the same
window. See [Testing](../TESTING.md) for the full native check.

## November 13 — Verify the mob target marker in Forever

Restart Forever and turn on enemy nameplates with `V` if needed. Target an
attackable mob, switch targets, and clear the target. In **Markers → Customize**,
change the symbol, color, and size while a mob is selected. Confirm that the
preview and nameplate marker match and that the settings survive `/reload`.
Use **Marker above targeted mob** to check the toggle. Repeat in a dungeon to
confirm nameplate access there.

## November 13 — Verify the party map fallback in Forever dungeons

Group Compass 0.11.12 uses map coordinates for party bearings when the primary
position API has no usable pair and both players are on the same UI map. Restart
Forever, enter a dungeon with a teammate on the same floor, then run
`/gcompass status` and `/reload`. Read `GroupCompassTrackingReport` in that
character's `SavedVariables/GroupCompass.lua` to see the source counts or failure.

## November 13 — Verify TomTom waypoint routes in 0.11.11

The TomTom waypoint list opens independently of route availability. Offline
checks against the installed TomTom registry and Shortest Path API passed.
Restart Forever, right-click the cyan icon, open TomTom waypoints, and select a
nearby saved point. Confirm the name is listed and the golden path draws.

## November 13 — Verify party routes with Shortest Path API v2

Group Compass 0.11.10 accepts API v1 and v2 after the installed Shortest Path
Forever v1.35.2 update exposed API v2. Party members now opens even when routing
is unavailable. Offline regression and installed provider API checks passed.
Native verification remains open. Fully restart Forever, right-click the cyan
icon, open Party members, then select a nearby teammate outdoors. Confirm the
name is listed and a route draws on the map. If the row shows an asterisk, hover
it for the reason. See the November 13 project checkpoint for verification details.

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

Updated 2026-11-02. No deadlines have been assigned.

## Captured target versus known-routable control — November2

- Native capture received. paths0/no walk, minimap visible/alpha1/radius valid,
  zero strokes; world closed. Exact coordinates reproduce unreachable in actual
  engine; full search settles no plan. Same-start nearby anchors route correctly.
  Path code and14 Kalimdor Nav chunks identical to installed Foreverv1.22.14.
- GC-218 / HC-011 | OPEN CONTROL TEST | Tony | In Teldrassil create
  /tway 58.6 44.8 Path test; select from GC right-click > TomTom waypoints; wait15s.
  If drawn, original destination's engine refusal explains no line. If absent,
  capture this valid point with /path report then /reload; investigate extra issue.
  No runtime changes or invented route/data fixes in this diagnostic turn.

## Both maps still lack path — November2

- GC-218 / HC-011 | EXACT TARGET REFUSAL REPRODUCED; NATIVE CONTROL PENDING | Tony + Codex | Both maps fail on
  Hardcore after hc-test.8; do not claim projection repair fixed it. Settings on
  disk enable journeys/mapRoutes. New hc-test.9 /path report records geometry,
  strokes/visibility/alpha/radius/coordinates and stores a detached capture in
  character SavedVariables. /reload, reproduce with world map open, /path report,
  close and /reload; Codex then reads file directly. No GC runtime change.
- GC-118 | IMPLEMENTED | Private diagnostic capture installed. Seven suites,
  real terrain/repeated searches and116 source hashes pass. Native capture received; valid-point control remains pending.
  Archive GC-032 records implementation only; root-cause/fix gate stays open.

## Stock API correction and intermittent route — October 30

- GC-117 | IMPLEMENTED | Codex | 0.10.2 uses stock public API only; removed private
  getter/source dependency and proposal. RXP native settings handoff, owned Retry/
  Stop, no false path-success claim. 17 GC suites, unmodified v1.22.9/v1.22.14 API
  composition, 5 private suites, real repeated/moved-goal terrain checks PASS.
  GC-030 records implementation; no native navigation pass claimed.
- GC-116 | SUPERSEDED | 0.10.0 custom source API violated clarified R18. Removed
  from source in hc-test.7; two inert installed files remain after deletion was
  blocked by automatic approval review. New TOC references neither file.
- GC-217 / HC-008 | READY TO VERIFY | Tony | Fully restart; test named point A,
  move, select B and return to A through the cyan launcher's right-click menu.
  Check both maps, Retry/owned Stop, member snapshot and native RXP Resume guide.
- GC-218 / HC-009 | FIX INSTALLED, NATIVE RETEST | Tony + Codex | Native report
  received hc-test.7: player-owned settled66s route, no errors, RXP off, OpenMap1.2.1.
  Approximate replay yields five points/67s. Found and reproduced an independent
  SPF/OpenMap world-yard versus map-fraction projection bug; repaired privately in
  hc-test.8, six suites pass including actual map API/Route/Strokes composition.
  /reload, reopen same map, repeat points A/B/A after movement; check BOTH maps
  separately. No claim of native fix until observed. Same upstream v1.22.14 adapter
  is faulty and remains untouched; native unmodified Forever/OpenMap gate stays.
- GC-219 | OPEN CLEANUP | Tony | Automatic approval review blocked removing
  installed Classic/GuidanceAPI.lua and Classic/RouteSources.lua. They are absent
  from source/TOC and do not load after restart. Native behavior independent.

## Real party member / map-pin crash — October 29

- GC-115 | IMPLEMENTED | Codex | 0.9.4 handles Blizzard's pre-OnLoad pin reset.
  The new lifecycle regression fails on the exact original nil fill before the
  fix, then passes with party join/leave, recycling, map changes and Core/Maps
  composition. All 17 suites, TomTom API, ZIP and 29 installed hashes pass.
  Completed implementation archived as GC-028; native acceptance stays open.
- GC-216 | READY TO VERIFY | Tony + friend | /reload and confirm 0.9.4. Disable
  demo if active; /gcompass on. Stand nearby outdoors on the same continent and
  face the friend. Check name/class color, both maps, opening/closing/zooming and
  zone/world switches with OpenMapClassic enabled, then party leave/rejoin.
  If absent, capture /gcompass status and any fresh Lua error.

## Empty waypoint list with a provider journey — October 27

- GC-114 | IMPLEMENTED | Codex | 0.9.3 identifies RestedXP/TomTom route ownership
  through existing public API; unknown journeys get honest fallback. Waypoint
  window links Route settings. Existing owned deletion cancellation preserved,
  foreign routes untouched. 17 suites/package/29 hashes pass. Archive GC-027.
- GC-215 | READY TO VERIFY | Tony | Reload, read new source status with zero
  points, open Route settings. If RestedXP is identified and only manual routes
  desired, disable Follow RestedXP guides and verify the path clears. Test manual
  Navigate/delete next. Actual source/clearing not confirmed from screenshots.

## Both-map rendering and XML warning — October 27

- GC-113 | PRIVATE FIX INSTALLED; RETEST | Codex + Tony | Gold paths on both maps
  confirmed by Tony/screenshots. Map.xml outer-glow warnings persisted (count 19).
  hc-test.5 defers all six XML atlas entries to checked Lua art assignment.
  Five private suites and 117 installed hashes pass. Archive GC-026; native
  HC-007: reload, close/reopen/zoom/hover main map with no artwork warnings.
- GC-111 / GC-210 | PARTIAL NATIVE CONFIRMATION | Tony | Both map lines render.
  Error-free map lifecycle, full destination/multi-stop appearance, next turns,
  movement/arrival, sustained RXP response, transports and Forever remain open.

## Compass appearance — October 27

- GC-112 | IMPLEMENTED | Codex | 0.9.2 Compass/Map markers tabs, saved live width,
  height and font sliders with bounds/readable minimum. Shared bearings and rows,
  updated collision/hover, off/reset behavior. 17 suites, actual TomTom API,
  package checks and 29 installed hashes pass. Archive implementation GC-025.
- GC-214 | READY TO TEST | Tony | /reload, cyan button > Compass. Drag all three
  sliders through limits, including large font/small width. Check actual bar,
  minimum-height help, hover/alignment, tab switching and map controls. Choose
  sizes, reload, verify persistence; test off/on and Reset defaults at your UI scale.

## October 27 updates — implementation and native evidence

- GC-110 | IMPLEMENTED | Codex | 0.9.1 N/E/S/W, solo heading support, guarded
  facing and unchanged 46-unit frame. 17 suites, TomTom composition and package
  checks pass; 29 installed hashes match. Completed implementation GC-023.
- GC-213 | READY TO TEST | Tony | /reload then /gcompass on. Turn the character
  through all directions while solo and in demo. Check cardinal/member alignment,
  readability, off/on and real waypoint behavior at your UI scale.
- GC-111 | PRIVATE FIX INSTALLED; RETEST | Codex + Tony | Golden minimap line
  confirmed by Tony. Big-map StopPin nil-atlas error reproduced offline. Separate
  hc-test.4 provides shipped-art fallbacks for goals/numbered stops. Four private
  suites and three terrain/geometry cases pass, 117 installed hashes match.
  Reload and reopen the failing map; native gate HC-006. Archive GC-024.
- GC-109 / GC-210 | PARTIAL NATIVE EVIDENCE | Tony | Minimap gold rendering is
  confirmed, but world-map art recovery, sustained RXP responsiveness, next turns,
  movement/arrival, transports and Forever remain open. Do not mark full routing done.

## Routing integration — selected architecture; implementation remains open

- GC-104 | IMPLEMENTED | Codex | Optional API Navigate/Replace/Stop/status and
  missing-provider behavior shipped in 0.8.0. Native controls gate remains GC-209.
- GC-105 | RETIRED APPROACH | Tony requires stock upstream only. Custom guidance
  getter/proposal removed. Use native Shortest Path arrow/compass for next turns;
  reconsider only if the maintainer independently publishes a supported getter.
- GC-106 | HIGH | PRIVATE BUILD INSTALLED; NATIVE GATE OPEN | Codex + Tony |
  Separate shortest-path-hardcore-test sibling workspace, no distribution or Git
  mutation. Provider-local fallbacks address missing native navigation plus map,
  cooldown, minimap and flight tracking APIs. 117 installed hashes match; offline
  geometry/guide checks pass. First native load failed on unknown navigation
  events; hc-test.2 guards them and both real initializers pass a strict registry
  regression. Native HC-001 retest/HC-002 and transport audit HC-003 remain
  in its STATUS.md. Forever source unchanged; combat pauses accepted for routes.
- GC-109 | HIGH | PRIVATE WATCHDOG FIX INSTALLED; RETEST | Codex + Tony |
  RXP triggered a native hazard/planner timeout on October 27. hc-test.3 defers
  initial/reused/timer planning to the existing budget and adds zone checkpoints.
  Three private suites, penalty equivalence and cold asynchronous terrain/cost
  checks pass. Native responsiveness/route rendering remain private HC-005.

## Next implementation

- GC-101 | HIGH | READY TO TEST | Tony | Validate the installed 0.5.0 thin horizontal
  strip at his UI scale. All markers/names/distances use their respective shared
  baselines; the 46-unit height and native appearance need his review.
- GC-102 | HIGH | OPEN | Codex + Tony | Refine visual presentation after the compact
  layout is reviewed: center cue, spacing, background contrast and collision rules.
- GC-103 | MEDIUM | READY TO TEST | Tony + another player | Verify 0.5.0 collision
  handling: crowded name labels stay on one row and full names remain in hover;
  every true bearing tick is retained. Minimap badge overlap is still separate work.

## TomTom waypoint integration

- GC-108 | IMPLEMENTED | Codex | 0.9.0 shared TomTom points, automatic bar sync,
  native settings links, creation/facing help, one-time legacy import and API-backed
  Edit. Removed independent placement/store/waypoint map rendering. Archive GC-019.
- GC-212 | HIGH | READY TO TEST | Tony | Fully restart; use Waypoints & help,
  configured map shortcut, face point, verify automatic bar/list and no duplicate
  map pins. Test Edit/Cancel/name/icon/arrow, native settings, reload/profile,
  removal/import and ordinary group/demo behavior. 17 local suites plus actual
  TomTom API composition pass. Tony reports things look good and requested a local
  check-in October 26; detailed native acceptance checks remain unconfirmed.

## Historical waypoint editing

- GC-107 | IMPLEMENTED | Codex | 0.8.1 name + ten-icon editor, automatic map-create
  entry, Edit row and left-click pins on both maps. Save/Cancel/Enter/Escape and
  legacy/persistence/capacity protections pass locally; archived implementation GC-018.
- GC-211 | SUPERSEDED BY GC-212 | Tony | Reload 0.8.1; create on zone map, name and
  pick a tile, Save, reopen from both maps/list, cancel a draft and reload. Verify
  layout/focus/ten shapes, all three labels, saved data and ordinary member/map UI.

## Ready for client verification

- GC-209 | HIGH | READY TO TEST | Tony | Restart for 0.8.0; test saved-point
  Navigate/Replace/Stop/status and no-provider fallback in Hardcore. Existing
  waypoints/options/member behavior must remain usable. 16 local suites pass.
- GC-210 | HIGH | PRIVATE PROVIDER NATIVE TEST PENDING | Tony + Codex | Verify actual SPF map
  routes, proposed next-turn API, ownership transitions, combat resume, transports
  and cross-continent recovery with a compatible provider/client. Private
  v1.22.9-hc-test.3 is installed after startup-event/watchdog fixes; native retest pending.


- GC-208 | SUPERSEDED BY GC-212 | Tony | Restart for 0.7.0; test Alt-click zone-map
  placement, named save-current-location, coordinate command, all three views,
  removal/reload/per-character persistence, off/demo recovery, mixed groups and
  cross-world/missing-data behavior. 14 local suites pass; native review pending.

- GC-207 | HIGH | READY TO TEST | Tony | Verify 0.6.1 cyan launcher; open border-button
  options without a party, verify ten icons, two size sliders, effects/colors,
  reset, close/Escape, saved reload and draggable border position. Check real map
  markers and pin/animation reuse with a party. Local 12-suite coverage passes.

- GC-206 | HIGH | READY TO TEST | Tony + another player | Version 0.5.1 remote
  continent labels: /reload and /gcompass status with the current distant member;
  verify name/continent or explicit world-area fallback. Rejoin on the same world
  area and verify normal direction/distance resumes with no stale remote label.

- GC-201 | HIGH | READY TO TEST | Tony | Restart WoW and confirm 0.5.0 loaded.
  Run /gcompass demo; turn the character and walk. Verify motion, distance, behind
  hiding and /gcompass demo reset. Local tests pass; native motion not yet confirmed.
- GC-202 | HIGH | READY TO TEST | Tony + another player | Test real-party direction,
  distance, names and default class colors. The other player needs no addon.
- GC-203 | HIGH | READY TO TEST | Tony + another player | Check world-map party pins
  and minimap badges at each zoom, rotating/nonrotating mode, indoor/outdoor switch,
  roster changes, disconnects, zone/floor changes and unavailable coordinates.
- GC-204 | HIGH | READY TO TEST | Tony | Verify 0.5.2 continues tracking during
  combat/instances whenever coordinates are readable. Test unavailable-data clearing
  and recovery; off/demo still clear live map markers. Native dots are unaffected.
- GC-205 | MEDIUM | NOT YET AVAILABLE | Tony | Verify Forever separately when a
  client is available. Classic success is not evidence of Forever compatibility.

## Later backlog and unresolved choices

- GC-301 | MEDIUM | BACKLOG | Codex | Saved appearance/button position shipped
  in 0.6.0. Assess compass position/scale and independent view toggles later.
- GC-302 | LOW | BACKLOG | Codex | Consider a clearly labeled map/minimap solo demo
  in a dedicated preview. No synthetic locations are currently put on real maps.
- GC-303 | LOCAL CHECK-IN | Tony authorized 2026-10-23 | Initial source/tests/docs
  check-in requested. Git log/status identify the resulting commit. Remote push
  remains unrequested; further Git mutations require explicit authorization.
- GC-304 | LOW | USER SETUP | Tony | Enable Google Docs offline availability or sync
  the Drive project for offline use if desired. Local Markdown notes already exist.

## Ongoing project-memory work

- GC-401 | ACTIVE | Codex during this task | Keep this queue, PRD, design decisions,
  current progress and completed archive consistent after meaningful work.
- Preserve stable IDs when work moves to the completed archive. Record date, outcome,
  verification and residual limits; do not archive an open client validation gate.
- Store PRD updates in 01 Requirements, design assets in 02 Design, active work in
  03 Work, and completed records/superseded release packages in 99 Archive.
- Keep the native project-memory Doc as the resume entrypoint. Local Markdown
  copies and Drive file snapshots are dated mirrors, not automatic synchronization.

## November 4 — native launcher tooltip confirmed

Tony reloaded and confirmed that the cyan Group Compass icon inside Leatrix
shows Group Compass with left-click, right-click and drag help. This closes the
reported GC-224 tooltip failure; saved-drag and standalone/Forever gameplay gates
are not inferred from that confirmation. All 19 Lua 5.1 suites, structure check,
actual Forever TomTom launcher-library composition and git diff --check pass
again before the requested checkpoint. No provider or SavedVariables edits.

Native update November 4: Tony reports seeing the marker. The saved-toggle UI and party-only exclusion checks still await confirmation; direct him to cyan left-click > Map markers, below Marker colors. Do not infer Forever/instance acceptance from this observation.
