# Class-icon failure capture 0.11.23 — native Forever verification

## 0.14.8 Other addons without world-map shortcut

Real options-page composition regression asserts no Open world map button exists
and exercises remaining Shortest Path settings, TomTom settings and report links.
Native: reload > Other addons, verify those three links and no map shortcut.
Earlier waypoint0.14.7 visual/arrival gates remain open independently.

## 0.14.7 single-line waypoint rows; no inner scroll box

Offline checks require one left-aligned non-wrapping saved name/zone/coordinates
line, no saved-list ScrollFrame, and inline container height following the point
count. Permanent name/coordinates are also one line with controls below. Existing
CRUD/keep/filter/navigation tests remain active. Native OPEN: reload, inspect
one-line labels/buttons below, main-page-only scrolling and reachability of every
saved and Permanent row. Add/delete/filter points and confirm footer/Permanent
section follows the changed list size. Full labels/owner details remain in hover
tooltips for unusually long entries. Native font appearance is not established
by offline layout assertions.

## 0.14.6 readable waypoint rows and control scope

Offline: saved row title width450/wrap/28px, independent zone/coordinates line,
and permanent title width294/wrap/28px with visible coordinates. Existing editing,
navigation, deletion, keep/filter toggles and hosted-page tests remain active.
Native OPEN: reload; inspect long names (Deneb, GearQuest, Dalaran) and locations
at normal/small screen scales. Confirm buttons below saved names do not overlap
details, the saved-list viewport shows three94px rows, both scrollbars reach all
entries, and Permanent check/Navigate rows show names and coordinates. Add waypoints
must clearly contain Keep after arrival; Saved waypoints must group the other-addon
filter with its scope explanation. Toggle/add/edit/remove/navigation behavior and
selection persistence must stay unchanged. No native pass claimed by offline tests.

## 0.14.5 keep user waypoints after arrival

Offline coverage verifies checkbox propagation for paste and current location,
saved/cleardistance0 creation, editing retention, exact-UID conversion, failure
rollback, rejection of foreign collisions and manual deletion. Actual installed
TomTom4.4 registry and ReloadWaypoints are exercised with UI pins doubled.
Native OPEN: reload, paste a point with Keep after arrival checked, approach it
and confirm it remains; reload and confirm retention; Remove and confirm it stays
deleted after reload. Unchecked must use the current TomTom default. Existing
routes/arrows must stay unchanged. Deneb is a personal kept point, not a catalog
entry; built-in catalog stays107. Physical NPC placement/stock remains unverified.

## 0.14.3 waypoint management consolidation

Offline: quick-menu Manage waypoints opens the shared waypoint page and closes
the menu; recalculate/clear retain retry/ownership guards. All107 permanent rows
have checkbox/Navigate, inline under saved TomTom points. Navigate accepts valid
unchecked catalog entries without changing selection; invalid keys, combat and
missing provider remain guarded. No duplicate Permanent sidebar or point storage.

Native OPEN: reload, right-click > Manage waypoints, scroll down and verify all
Permanent locations are present with readable hover details, checkbox and Navigate.
Check/uncheck and verify quick-menu filtering/reload persistence. Navigate an
unchecked entry, then Recalculate this route and Clear waypoint route; ensure
saved points and external journeys are preserved. Verify small-screen scrolling,
all/none and existing TomTom Edit/Remove/Replace controls remain usable.

## 0.14.2 shared quick-menu checkbox

The same Show waypoints from other addons checkbox is also fixed above Reload UI
and Done in the quick waypoint menu. Offline checks exercise its click without
closing the menu, external-setting synchronization and bounded menu sizing with
large lists. Live: toggle in either place, open the other and verify matching
checks, filtered rows and compass markers; verify the footer remains reachable
on a small screen and after scrolling. Native appearance remains open.

## 0.14.1 addon-managed waypoint visibility

Offline coverage: default hidden, show/hide list and compass markers, owner label,
per-character reinitialize persistence, provider point preservation, Find access
for accepted routes, menu refresh notification and real checkbox callback.
Live check: reload, Waypoints & help > Show waypoints from other addons. Books
Forever/Questie points should return with owner labels in the list and right-click
menu, and appear on the compass when locatable. Uncheck to hide them again; own
TomTom and selected Permanent waypoints remain. Reload to check persistence.
An already accepted route must continue; the checkbox does not hide provider-owned
map pins or independent arrows. Native appearance/behavior not yet verified.

## 0.14.0 Permanent waypoints — native acceptance OPEN

Native UI verified November 23 via computer use: shared sidebar, 107-entry count,
all/none/individual checkboxes and count refresh, Stormwind coordinate tooltip,
and scrolling to the final Ironforge trainers. Original zero selections restored;
options closed. No live route or reload test performed. Remaining steps below
are still open; NPC placement is not established by this UI check.

Restart Forever. Cyan left-click > Permanent waypoints: verify the 107-entry list,
city and trainer grouping, individual checkboxes, Select all/None and scrolling
with sidebar navigation still visible. Right-click must show only checked entries
in their own section, without a category drilldown; None removes that section.

Check one SW and one IF point and request their golden paths. Reload and confirm
selection persistence, unchanged existing TomTom points/icons and no automatic
creation of TomTom points. Unchecking an active destination must not stop its route.
Test stock SPF missing, combat guards, retry and stop. Sample actual trainers,
especially Forever Stormwind coordinates, IF shaman, pet/portal/demon support,
city arrivals and indoor/floor access. Sources/limits: PERMANENT_WAYPOINTS.md.

Offline targets: 23 suites plus two removal startups; 47 syntax checks; catalog
validation, actual checkbox/shared-page/menu composition, saved reload, no TomTom
dependency and stock route API/provider/combat/retry checks. See current status
for executed results. Native page rendering passed; route rendering and NPC
placement remain unverified.

##0.13.8 untargeted PvP icons — current native gate

Reload in PvP with nearby visible enemy nameplates. Clear your target: eligible
enemies should acquire class badges after data becomes available, without selecting
them. Check targets change and multiple untargeted players. Existing yellow/red
native targeting tint, glow and close flash must remain intact.

If missing, run /gcthreat status while target is clear, reload to save. One report
now contains class-icon skip/pending counts, nameplate show-enemies/show-all CVars,
target presence and threat effects. Capture again with a selected enemy if needed.
Private/forbidden data is still unavailable; retry does not bypass restrictions.

Offline reproduction: class nil on plate creation, later public class without any
new event stayed hidden before the fix. New existing-driver retry makes it visible
within0.2s and disarms; player metadata recovery/removal/disable also tested. Core
badge file was identical across0.13.1–0.13.7; tint/effects functions still match
0.13.1 line-for-line. This proves a refresh gap, not the exact native cause of the
reported target-only behavior. Native confirmation remains OPEN.

##0.13.7 current live warning controls acceptance

1. Reload > Threat awareness > Hunter > Edit warning. The labeled blue preview
   stays visible. Drag it: pointer movement must remain smooth while polling;
   release then Done. Reload and confirm saved position.
2. Warning color opens WoW's native picker. Change color and observe immediately;
   Cancel restores original. Confirm chosen color and live size persist on reload.
   No RGB or numeric position sliders should remain. Native picker must remain above the preview and be fully clickable; closing it
   restores the preview foreground.
3. Adjust Warning duration1–30s (default5). Real Cheetah aggro text persists for
   that interval after last confirmed threat; continued threat refreshes it.
   No new sound during hold. Aspect exit/death/OFF clears immediately.
4. Done ends manual preview without fake aggro; module OFF stops it. Existing
   sound dropdown/preview/repeat still work. Capture status if text is invisible.

Offline: real drag-handler saved coordinates and polling-anchor stability,
persistent edit/Done, native-picker live RGB/cancel, duration bounds/UI/persistence,
held-text expiry without audio, class/aspect/death/OFF and all previous suites.
Native appearance/color picker/gameplay acceptance remains open.

##0.13.6 current warning visibility and sound acceptance

1. /reload > cyan left-click > Threat awareness > scroll to Hunter. Open Warning
   sound dropdown; choose an added sound, Test sound, reload and confirm selection.
2. Test warning: Preview plus configured text should appear for5s at configured
   position/color/size, above normal panels. It must disappear, make no sound and
   never indicate real aggro. Check repeated previews and module OFF cleanup.
3. Hunter+Cheetah+actual aggro: text and selected sound; aspect exit/death/threat
   loss clears it. Recheck world/PvP/dungeons within readable-data limits.
4. If text is still missing, /gcthreat status while active (or during preview),
   then reload. Reportv4 includes shown/visible/font/bounds/position. Exact native
   cause and final combat visibility remain open until observed in game.

Offline coverage: shared real dropdown opening/selection/additional sounds/closing,
preexisting sound indices, silent preview/expiry/updater removal, foreground/text
alpha, font failure fallback/diagnostic, and earlier Cheetah behavior.

## Current0.13.3 native checks

1. /reload; right-click cyan icon. Gold left-aligned section headings have counts;
   empty sections use indented gray sentences without separators/buttons. Check
   empty and populated parties/waypoints, long names and scroll without drilldown.
2. Efficiency: inactive racial/seal/aspect, XP and stones are gray; actual active
   buffs light up with green time on the icon. Check expired/missing/unknown states,
   sleeping-bag item art and stacks. Stealth/Shadowmeld must not appear.
3. Hunter + Cheetah + actual mob aggro: red text and raid-warning sound. Switch
   aspect or lose aggro: clear immediately. No warning on another class/no Cheetah.
4. Threat awareness > Hunter: edit message (Enter/Escape), size, X/Y, RGB, sound
   choice/preview/mute and repeat (0 once; otherwise selected seconds). Reload and
   confirm saved preferences. Test NPC/PvP/dungeon boss and absent nameplates.
5. Secret/restricted threat may prevent alerts. Capture /gcthreat status then
   reload; do not treat combat alone or a red native badge as proof the alarm can
   read targeting. Native safety/data/sound/appearance are not established by mocks.

Offline:22 suites + two removal startups,45 Lua syntax checks; menu empty-state
reuse/actions, gray/active icons/item art/timers and warning trigger/clear/class/
death/secret/no-plate boss+PvP/mute/repeat/configuration/persistence coverage.

## Efficiency Alerts — 0.13.2 current native gate

1. `/reload`; cyan icon left-click > Efficiency Alerts or `/gcefficiency`.
   Check compact native action-button art, no dashboard lists or camp/tent icons.
2. Hunter: one aspect indicator. Switch aspects using the normal action bar;
   icon/checked state updates, including in combat. Paladin: one seal indicator,
   without extra aura/blessing entries. Other classes: only documented upkeep.
   Combined-family indicators do not cast; single-spell/racial secure clicks do.
3. Check active highlight vs unusable dimming, separate native cooldown swipe
   and green buff time, ! missing, ? unknown and sleeping-bag stack count.
4. Toggle weapons/racials/XP/class groups; adjust icon size and width. Combat
   layout edits wait until combat ends. Verify no overlap at your UI scale.
5. Drag settings by its heading. Click Move bar: settings closes; drag bar title,
   click Done on bar. Reopen settings and confirm all navigation still works.
6. Reload: group choices, size, width and bar position survive. Check food XP,
   bag stacks, rested reserve tooltip and temporary weapon enhancement state.
7. Report any missing learned racial/upkeep spell with `/gcefficiency status`.
   The offline suite uses frame/API doubles; these live checks remain open.

## BlizzVision rename — 0.13.1 (historical checks retained)

Restart Forever and confirm AddOns lists **BlizzVision**, the cyan launcher hover
and options heading say BlizzVision, and startup/status messages use that name.
`/blizzvision`, `/gcompass` and `/groupcompass` must open the same existing window;
`/gcthreat` and `/gcefficiency` remain supported. Check left/right-click and saved
minimap placement, appearance, Efficiency group choices and saved TomTom points
survive. A fresh route still uses the stable provider owner GroupCompass; its
report may show that internal name. No saved-data migration is required.

Offline regression checks the new title/startup/tooltip/broker labels, all main
aliases, legacy registration/DB identity, plus all existing feature suites.
Package filename is branded; its sole addon root remains GroupCompass. Existing
Efficiency/native UI/route/threat gates below still apply.

## Efficiency Alerts — 0.13.0 (historical; superseded by 0.13.2)

1. Fully restart Forever for the new TOC/SavedVariables files. Cyan GC icon >
   Efficiency Alerts (sixth peer navigation entry, before Other addons), or
   `/gcefficiency`. All navigation stays visible. Bar defaults on.
2. Compare its spell icons with the native paladin aura bar: same small-button
   template, checked active state, white/dim usable state and dark cooldown swipe.
   Hunter: click Monkey/Hawk/Cheetah out of combat, then use the prepared buttons
   in combat. No spell may cast merely because threat appears or a timer updates.
3. Gnome: verify Eureka/Escape Artist; Night Elf: Elune's Light/Shadowmeld. Other
   races use learned racial spellbook entries. Check ranks deduplicate, passives
   and direct attacks/heals stay out, and newly learned self-buffs appear.
4. Cast a short buff with a longer cooldown: green B duration and native cooldown
   must coexist. Shield/Intellect timers must not look like cast cooldowns. Check
   active removal/expiry, low resources, global cooldown and restricted states.
5. Equip a weapon and shield: only the weapon should have an enhancement reminder.
   Apply/remove stone/oil/poison/imbue. Check active duration and MISSING; switch
   weapons in combat and verify layout waits until combat ends, without errors.
6. XP: verify actual food XP tooltip (plain food is not assumed sufficient),
   sleeping-bag 1/3 vs 3/3 stacks, rested-XP reserve and Camp Tent reuse debuff.
   Tent CD must be amber CD text, not green B. At >=5% of level in rested reserve,
   a tent is not needed. Resting aura alone must not satisfy earned bag stacks.
7. Camp: test class-equivalent buffs and an actual combined Camping aura.
   Unresolved combined components and restricted food/auras must say ?, not MISSING.
   Non-English XP/camp matching is deliberately unknown unless positively matched.
8. Toggle every group and entire bar; change icon size20-48 and width280-1000.
   Move using the blue selection/title drag; right-click title opens settings.
   Reload and verify position, preferences and report survive. In-combat changes
   must queue until combat ends. Existing route/waypoint/threat pages must work.
9. If missing/incorrect, `/gcefficiency status`, then `/reload`, and report which
   racial/class/buff was present. Read GroupCompassEfficiencyDB.report; no upload.

Offline:22 suites plus startup replay without Threat and without Efficiency;
model and real UI doubles cover race/class/learned filters, rank dedup, newly
learned self-buffs, aura errors/secrets, equivalent/combined camps, food-tooltip
XP evidence, stack restrictions, tent reuse/rest reserve, weapon slots, native
art/secret color/duration handoffs, secure attributes, combat deferral, settings,
persistence and legacy adapters. Native secure execution/art cannot be proven
by doubles. Existing UI work and pending route/threat checks are preserved.

## Shared settings and flat destinations — 0.12.0 (current)

This section supersedes older popup/tab navigation steps below.

1. `/reload`, then left-click the cyan icon or `/gcompass options`. Select all
   five left-side pages. The same shell and category list must stay visible;
   Done/X/Escape close it. Reopening keeps the last page. On a small UI scale,
   verify the shell fits and Markers scrolls without cutting off controls.
2. Markers: toggle the targeted-mob marker and change Symbol, Color and Size
   inline. Check its preview and actual target; there must be no Customize popup.
   Scroll to map settings and check dropdowns/previews. Switching page or closing
   the shell must dismiss an open dropdown. Party/PvP class controls still work.
3. Waypoints & help: save current location, paste `Westfall 37.4 50.7 Test`, edit
   a point and navigate. Verify immediate list/compass updates and persistence
   after `/reload`. Enter submits; Escape cancels field editing without closing
   the shared shell. Switching pages closes a per-point editor and clears focus.
4. `/gcthreat` selects the Threat awareness page in that same shell. Check each
   existing toggle and distance slider, diagnostic report and OFF behavior.
   Repeat the nameplate/native-secret behavior checks below; page migration does
   not establish native threat acceptance. Removing the optional module must
   leave the other four categories functional.
5. Other addons: Open world map, TomTom, RestedXP, Shortest Path and Route report
   open their native controls. The first two links must be absent on Waypoints.
   Missing providers report an error without closing our window. Opening an
   already-open map must not toggle it closed.
6. Right-click icon: members and points are direct rows under separate headings.
   Select each without entering another page. Hover unavailable rows for why;
   recheck combat, missing provider, retry/stop ownership and Reload UI. Test long
   lists scrolling and shorter lists clearing old rows. Route behavior is unchanged.

Offline regression covers shared real-module composition, missing TomTom,
optional-module removal, page/control reuse, small-screen fit, moved links,
waypoint CRUD/paste/escape, flat selection and long-list recycling. All 21 Lua
suites and no-module startup pass. Native rendering, positioning, scrolling,
provider handoffs and reload persistence remain client checks. New alarms,
attacker strip and per-band appearance controls are not implemented here.

## Red-icon size and flash — 0.11.29

Reload 0.11.29. Check yellow/normal, red/larger at far range, then red/larger and
flashing inside Red within (default 15 yd). The class image/ring pulse between
full and 35% opacity every 0.2s; the halo stays steady. Unknown or a bracket
crossing the threshold must stay steady. A yellow enemy nearby must stay normal
and steady. Change Red within and confirm the new boundary.

GC icon > Threat awareness > Flash red icons at close range OFF keeps enlargement
without flash. Glow OFF removes only the halo. Reload to check the flash opt-out
persists. Switch targets, reuse/remove plates, leave PvP and disable the module;
ordinary class badges must regain full alpha with no enlarged copy left behind.
Native secret class/target rendering, popup spacing and visible timing need live
verification. Offline tests use opaque native doubles and the existing poll.

## Restricted target colors — 0.11.27

Reload and confirm version 0.11.27, then test a nearby enemy player selecting
you and someone else. The icon/glow should alternate red/stronger and yellow/soft
without flashing. Restricted targeting uses native colors and says **Target shown
by icon**; Lua does not learn which state is shown. Missing/failed native APIs
stay yellow and say **Target unknown**. Verify glow OFF still leaves the targeting
border, and experiment OFF removes its tint. Check plate reuse and party colors.

If it fails, run `/gcthreat status`, then `/reload`. Report version 3 adds seen,
processed, skip reasons, restricted targets and native target icons. Positive
native counts mean the display path was called, not that Lua knows who targeted
you. No active processed plates at capture cannot verify an actual target change.
Offline regression uses opaque values and native API doubles; actual native
secret colors, alpha and visible transitions require this live test.

**November 19 result:** Tony confirms enemy class icons work after 0.11.26.
The missing-icon case is closed by user visual confirmation, without a fresh
post-fix report. The capture instructions below are retained for regressions.
Glow/target changes, distance accuracy, plate reuse and party restoration still
need independent checks. Historical pre-fix uncertainty below is superseded for
the specific missing-player-icon symptom only.

November 19: the 0.11.25 Warsong Gulch capture reports four plates, zero drawn,
and `class restricted 4`. Version 0.11.26 adds a display-only native class-atlas
path for restricted enemy class strings. After reload, check real enemy badges
and capture status again. Expect positive drawn/visible/native class icons
counts when restricted class data is present. Check yellow/red halo transitions,
plate removal/reuse, and ordinary party icons after leaving PvP. A native API
failure must report `native class display failed`, never retain a stale icon.
The exact live rendering and secret-string formatting cannot be proved offline.

The November 18 0.11.25 build fixes the reproduced dense-array assumption in
both native nameplate scans. Its fixture with three teammates, a gap, and a
later enemy failed before the fix and passes after it. A keyed fixture also
passes. The actual saved report did not retain collection keys, so native BG
retest is still required and the original cause is not conclusively proven.

1. `/reload` after installation. In the BG, face a nearby enemy with an overhead
   health bar visible and run `/gcompass status`.
2. Copy the **Class icons** and **Icon scan** lines, including their full skip
   reasons. Note whether the command itself makes the icons appear, since it
   runs the normal refresh path before reporting.
3. If copying is inconvenient, `/reload` once after the command to save
   GroupCompassTrackingReport in that character's SavedVariables/GroupCompass.lua.
   Notify us when saved. No report is uploaded automatically.

Offline coverage checks mode and opt-out, each rejection reason, restricted
data, missing class textures, hidden/transparent markers, refresh errors, live
CVar handling and fresh capture persistence through Core. Actual BG input and
rendering remain native checks. No missing-icon fix is established yet.

# Threat awareness 0.11.24 — native Forever verification

1. Fully restart Forever after installation so the new TOC file and saved variable
   load. Confirm `/gcompass status` reports 0.11.26. Left-click the cyan minimap
   icon and choose **Threat awareness** in the left-side page list. Switch to
   Compass and back without losing navigation. Press **V** for enemy plates.
2. Open `/gcthreat`. Near an idle hostile NPC, check the distance bracket and thin
   bar above its plate. Move closer and farther without intentionally pulling
   a dangerous mob. Check unknown-level, neutral, stealth, and in-combat cases.
   These are estimates, not guarantees of safety.
   Confirm the NPC aggro bar sits just above the creature's name/health bar, with
   its text grouped above it. Check that NPC casting does not move the group or
   overlap it. Select the NPC and check the personal target marker for overlap.
   Confirm player distances still clear player cast bars below and
   do not cover the existing class icons above players.
3. In a controlled PvP test, have an enemy select and clear you as their target.
   The default class-icon border and soft halo should be yellow. If the client
   exposes targeting, `YOU` and a stronger red border/halo should follow target
   changes. Unknown targeting must stay yellow and say Target unknown.
   Independently check the distance bar: red within 15 yd, yellow up to 30 yd,
   green beyond 30 yd, gray unknown. A bracket crossing a boundary stays yellow.
   A yellow icon/red bar and red icon/green bar must both be possible. No pulse.
4. Toggle the PvP bar, distance text and glow separately, then adjust Red within
   and Yellow up to. Check bounds/order and reload persistence. Old single danger
   distance migrates to yellow, with obsolete pulse options removed. Disable main class
   icons, opt out of automatic PvP inversion, and leave PvP. Confirm no extra
   badge remains and ordinary party badges still work. Check a dungeon separately.
5. Run `/gcthreat status` while visible, then `/reload` to save the capture. Inspect
   `GroupCompassThreatDB.report` in account SavedVariables for range engine,
   known/unknown target counts, and restrictions/errors. Do not paste entire
   SavedVariables files containing unrelated personal data.
6. Run `/gcthreat off`. Confirm all extra bars, text, glow and target tints clear,
   leaving the ordinary yellow enemy border,
   and normal Group Compass still works. Reload and confirm it stays off. Use
   `/gcthreat on` to resume. Compare normal party, waypoint and route behavior.

Offline checks use `python scripts/run_tests.py` (21 suites plus a startup replay
without the experiment), `python scripts/check_structure.py`, Lua 5.1 compilation,
and `python scripts/build_zip.py`. Frames, live units, range and target APIs,
PvP restrictions, and SavedVariables disk writes require the native test.
See [module isolation and limits](THREAT_AWARENESS.md).

# Pasted TomTom waypoints 0.11.15 — native Forever verification

1. Install 0.11.15 and fully restart Forever with Group Compass and TomTom enabled.
   Open **Waypoints & help** from the cyan minimap icon.
2. Paste `The Barrens 46.3 73.9 Burned Tower` and click **Add Waypoint**. Paste
   `Westfall 37.4 50.7 Burned-Out Remains` and press **Enter**. Confirm both
   names and coordinates appear in the list and on the corresponding TomTom maps.
3. Add a coordinate-only point in your current zone, away from your current
   position. Face it and verify its compass marker and TomTom map pins appear
   immediately. Confirm the active route and TomTom arrow stay as they were.
4. Submit an unknown zone, an ambiguous abbreviation, and an out-of-range
   coordinate. Confirm the message stays beside the field and no waypoint is
   added. Press **Escape** in the field to clear the draft while the window stays
   open. Use **Save my location** separately to verify its existing behavior.
5. Run `/reload` and verify the pasted points reappear in the list and on their
   maps. Use **Navigate** on a nearby point to verify the separate route action.
   With TomTom disabled, verify the window explains how to enable it.

Offline coverage uses `python scripts/run_tests.py` and
`python scripts/check_tomtom_offline.py TOMTOM_DIRECTORY`. The second check runs
TomTom's installed add and reload routines against an in-memory saved profile.
WoW map data, UI frames, and SavedVariables writes still need the native test.

# Current target: unmodified Forever — November3

See [FOREVER_LAUNCH_CHECKLIST.md](FOREVER_LAUNCH_CHECKLIST.md) for the current
versions, API/engine checks and native gates. Hardcore checkpoints below are
historical secondary checks, not launch acceptance. GC menu versus working
Alt-click still needs exact saved-goal comparison; GC-218 remains open.

# Stock API integration 0.10.2 / hc-test.8 — native GC-217 / HC-008, GC-218 OPEN

1. Fully exit/reopen Hardcore. Confirm GC 0.10.2 and SPF v1.22.9-hc-test.8.
   The two old provider app-support files are unreferenced and must not load.
2. Alt + right-click a nearby road to save a TomTom point. Right-click the cyan
   icon > TomTom waypoints > select its name. No second map click is required.
3. Check gold lines on both maps; walk to another position, select a second saved
   point and return to the first. Retry resubmits our current destination. This
   is the reported intermittent sequence and remains unverified in the client.
4. Select a nearby party member; verify a current-position snapshot, not pursuit.
   Retry and Stop affect only our route. Other sources use the provider's controls.
5. RestedXP guide settings... opens /path. Guidance > Follow RestedXP guides, then
   RestedXP guide > Resume guide. Automatic followers remain user-configured;
   disable Follow RestedXP guides there if only manual targets are wanted.
6. Blizzard tracked quest explains the missing Hardcore destination lookup.
   TomTom and RestedXP still have their own routing inputs. No next-turn marker
   is invented on our bar; use the provider's native arrow/compass.
7. hc-test.8 fixes the independently reproduced SPF/OpenMap world-yard projection
   bug. Reopen the same Teldrassil map and check main map AND minimap separately.
   Native report received from hc-test.7; exact successful retest remains open.
8. If the yellow-dot-only state returns, open Route report or /path report BEFORE
   changing the target. Paste it and indicate map Alt-left-click versus menu
   selection. No Lua error was reported; the exact cause remains unconfirmed.

Offline checks: python scripts/run_tests.py; python scripts/check_spf_api.py
PROVIDER_DIRECTORY; python scripts/check_tomtom_offline.py TOMTOM_DIRECTORY;
python scripts/build_zip.py (new archive only). The sibling provider verify.py
and check_engine.py include real Search/Walks/Nav repeated/moved-target checks.
UI/projection services are doubled; these do not establish native compatibility.

# First party-pin lifecycle 0.9.4 — native gate GC-216

1. /reload; confirm Group Compass 0.9.4 in chat or /gcompass status. If demo is
   on, /gcompass demo toggles it off. /gcompass on enables live display.
2. Join a friend nearby outdoors on the same continent. Face them with your
   character: their name/class color/distance should appear on the bar. Members
   behind you intentionally disappear until you turn toward them.
3. With OpenMapClassic enabled, open/close the world map, zoom between zone and
   world views and pan. Check party pins on both maps and continued compass
   updates, with no new nil-fill error. Leave/rejoin the party and repeat.
4. If absent, report /gcompass status and any fresh Lua error. A different
   continent or client-withheld coordinates still cannot yield a true bearing.

Automated: corrected pool reset-before-OnLoad regression reproduced the original
MarkerStyle.lua:13 error before the fix. All 17 suites pass afterward, including
pin recycling and real Core/Maps composition through three join/leave cycles.
Installed TomTom API composition and ZIP/source checks pass; all 29 installed
files match SHA-256. These are offline checks; native GC-216 remains open.

# Route source clarity 0.9.3 — native gate GC-215

1. /reload, open Waypoints & help with no TomTom points. If another journey is
   active, check the new status: RestedXP, TomTom arrow, or unknown separate journey.
   The screenshot's actual source is not yet confirmed; RestedXP is a likely cause.
2. Choose Other addons > Shortest Path settings. For a RestedXP-owned route, uncheck Follow RestedXP guides
   if you want only manual routes. Verify that guide path clears, then add a point
   and Navigate: manual routing should still work. Guide progress is unaffected.
3. Delete that routed TomTom point: our owned route should clear. With another
   addon's route active, deleting unrelated points must preserve it and Stop route
   stays disabled. Provider ownership and settings errors must remain visible.

# Compass appearance 0.9.2 — native gate GC-214

1. /reload; click the cyan minimap button or /gcompass options. The Compass tab
   opens first. Move Bar width (horizontal), Bar height (vertical), and Text size.
   Check immediate changes in the actual bar and visible values/limits.
2. Width is 320–1200 UI pixels. Height is 40–160, with its minimum also enforcing
   3 * text size + 16 (46 at default size 10; 76 at size 20). Text is 8–20.
   Check that increasing text updates both the height slider's lower limit and
   the actual bar when necessary. Reducing text does not discard chosen spacing.
3. /gcompass demo. Try smallest width with largest text, then largest width/height.
   Turn and hover: names/headings/ticks/distances keep shared rows and correct
   bearings; crowded names may hide but hover must retain identities. No clipping
   past the frame or overlapping rows. Review at your own UI scale.
4. Map markers tab: previous shape, map sizes, effect, colors and previews remain
   usable. Waypoints & help / TomTom settings and Done/X/Escape still work.
5. Choose custom sizes, /reload and reopen options: values and bar should persist.
   /gcompass off, change a slider, confirm it stays hidden; /gcompass on restores
   the chosen layout. Reset defaults restores 620/46/10 and existing map defaults.

Automated: 17 Lua 5.1 suites pass, including Settings/Core composition, callback
reentrancy when a slider's range clamps its value, persistent defaults/bounds,
78 geometry combinations, resized hover and off/reset behavior. Native UI remains
unverified. Package/source checks and 29 installed SHA-256 matches pass.

# Compass headings 0.9.1 — native gate GC-213

1. /reload, then /gcompass on. N/E/S/W should remain visible without a party.
2. Turn the character through a full circle. The direction faced moves to center;
   facing north shows W left and E right. Camera-only rotation should not move it.
3. /gcompass demo: headings and demo members move together. All names share one
   row, ticks another and distances another; headings have their own row. Check
   readability at your UI scale. The frame remains 620 by 46 units.
4. Toggle demo off, check a real waypoint/member, then /gcompass off/on. Missing
   facing should clear heading labels; missing coordinates alone should not.

For the separate hc-test.4 provider: /reload and reopen the map that failed with
StopPin.lua:107. Verify gold world-map lines plus a destination mark; close/reopen,
zoom and try a multi-stop guide. Tony has confirmed minimap gold lines; world-map
appearance, further timeout checks and movement/arrival remain open.

# TomTom integration 0.9.0 — current native gate GC-212

1. Fully restart WoW (new TOC module/dependency), enable TomTom and Group Compass;
   /gcompass status should report 0.9.1 (includes the 0.9.0 integration).
2. Cyan launcher > Waypoints & help: verify clear creation instructions, configured
   modifier, facing/visibility note, Open world map and TomTom settings. /tomtom
   remains the native settings shortcut. Compare displayed shortcut to its settings.
3. On a zone map, Alt + right-click terrain (default). Exactly TomTom's pin should
   appear; its point should enter our list and the top bar automatically. New points
   exit demo/enable live display. Face the point with the character and walk/turn.
4. Try /way 45 60 Camp and Save my location. No extra Group Compass map pin or
   Alt-left-click handler should interfere. Party map icons/hover still work.
5. Edit from our list: rename Camp and choose a shape, Save/Enter. Both TomTom map
   icons and hover names should update; the bar name follows. Cancel/X/Escape keeps
   saved values. Keep current icon preserves native themes/custom icons/portraits.
6. Test icon-only edits, renamed point and another active TomTom arrow. Arrow
   references should persist when known; an unidentified pre-existing arrow produces
   an explicit clear-before-rename message. Collisions retain the original point.
7. /reload and switch TomTom profile: saved points/edits and native profile scope
   should behave normally. Existing Group Compass records import once; deleting an
   imported point must not resurrect it on reload. Legacy records are retained.
8. Remove points through TomTom or our list: bar/list clear. Another addon's points
   are visible but read-only here. Invalid/missing data cannot leave stale bearings.
9. With over 20 local points, show nearest 20 only on bar; list all. Points behind
   or in another world do not get false bearings. Native window/palette sizing,
   scrolling and keyboard focus need review at Tony's UI scale.
10. Disable TomTom and restart: waypoint help explains enabling it, controls do not
    silently create a second store, and ordinary member/demo tracking still works.

Automated: python scripts/run_tests.py PASS 17 Lua 5.1 suites; read-only
scripts/check_tomtom_offline.py against installed TomTom v4.3.13 PASS. It executes
actual TomTom.lua registry/API/persistence methods with doubled UI pins. Structure,
package/ZIP checks and 29 installed SHA-256 comparisons pass. Gameplay is unverified.
Source fingerprints: docs/research/tomtom-integration-2026-10-26.json.

The following checks record earlier builds. Their independent waypoint placement
and custom waypoint map rendering are superseded; use GC-212 above for 0.9.0.

# Historical waypoint editor 0.8.1 — superseded by GC-212

1. /reload; /gcompass status should report 0.8.1. Restart if the manifest version
   has not refreshed. No party or routing provider is needed.
2. Press M, open a zone map, Alt + left-click terrain: one point is saved and its
   editor opens above the map, with name selected and ten gold icon previews.
3. Name it Camp, select Star, Save. Check the star on the world map/minimap,
   Camp in both hover labels and [WID] Camp on the compass when ahead/same world.
4. Left-click its world-map pin, then its minimap pin. Both reopen the same saved
   point. Right-click must not edit; releasing outside a minimap marker must not edit.
5. Options > Waypoints > Edit opens the same point. Try all ten tiles; selected
   outline must be clear, names readable, and Save/Cancel reachable at your UI scale.
6. Cancel, X and Escape discard name/icon changes. Enter saves. Cancelling a newly
   placed point retains its default saved pin; remove it through the list if unwanted.
7. Save my location with a name, then Edit its row. Remove a point and ensure it
   disappears from maps/bar. Keep Navigate/Replace/Stop behavior usable.
8. /reload: custom names/icons persist. Legacy points stay as gold pins until edited.
   Reset member appearance must preserve them. Edits must not change coordinates/IDs.
9. Verify normal map clicks, pan/zoom, group-marker hover and an actual grouped
   player remain usable; reused party markers must not open waypoint editors.

Automated: all 16 Lua 5.1 suites, structure/XML/artwork and ZIP checks pass.
Native editor layout/click/focus, other-addon interaction and reload need gameplay
confirmation. Golden routes/next turns still require the separate compatible provider.

# Routing API bridge 0.8.0 — native gates open

1. Fully restart WoW; /gcompass status should report 0.8.0.
2. /gcompass waypoints: verify Navigate/Replace, Stop route and routing status;
   absent provider should report it clearly and keep ordinary waypoints usable.
3. /gcompass route status and route ID should report the missing provider safely
   in the current Hardcore install. No live golden route is promised there.
4. With compatible SPF in Forever: request a route to a saved point; map routes
   belong to SPF. Active foreign guidance needs a second Replace click. Stop only
   cancels Group Compass ownership; /gcompass off/demo and removal stop our route.
5. Base SPF v1.22.4 has no GetGuidance: status must say next-turn API unavailable.
   With a supported getter/build, verify cyan next step, turn/walk, boarding,
   cross-world clearing, combat hide/resume, cancel/arrival/replacement/error and
   unchanged party data/shared bar baselines. Do not display a stale bend.
6. Reload preserves points/appearance; no automatic session-route restart.
7. 16 local suites and package/install hashes pass; actual provider navigation,
   native UI and full Classic provider compatibility remain unverified.

# Historical personal waypoints 0.7.0 — superseded by GC-212

1. Fully restart WoW; verify the current version with /gcompass status. No party required.
2. On a zone map, Alt + left-click terrain: one gold waypoint pin should appear
   without navigating/zooming. Plain clicks retain native navigation behavior.
3. Face toward the point: its gold [W1] name/distance should occupy the same marker
   baseline as members. Turn/walk; check distance, front/behind filtering, and hover.
4. Check minimap placement, rotation and edge clamping at different zooms. World-map
   pan/zoom and switching to a continent/another zone must not create wrong-map pins.
5. Options > Waypoints opens a scrollable personal list. Save my location with a
   name, use Enter/Escape, Remove, Done and Open world map. Remove clears all views.
6. Test /gcompass waypoint here My Camp and waypoint 45 60 Coordinate Camp. Names
   preserve case and UTF-8. Verify IDs/list/remove and the 20-point creation limit.
7. Reload: points persist for this character. Another character starts its own list.
   Reset appearance: points stay. Creating a point exits demo and enables live views.
8. Different continent/instance, nil/secret coordinates and unavailable APIs must
   omit invalid bearings; stored-zone world pins can remain visible. No stale pins.
9. Group with a real player: both people and waypoints appear, with distinct identities;
   crowded hover, roster changes, off/demo and world-pin reuse should stay correct.

14 Lua 5.1 suites and structure/package checks pass locally. Native map click hooks,
C_Map return values, artwork, UI and Forever still need in-game confirmation.

# Version 0.6.1 appearance settings — native checks pending

1. Fully restart WoW; confirm 0.6.1 with /gcompass status. A cyan head-and-shoulders
   minimap-border button should open options. /gcompass options is a fallback.
2. No party is needed for the two menu previews. Change all ten icons; check
   recognizable artwork, especially the default head-and-shoulders outline.
3. Change minimap/world-map sizes independently, including extremes (12/40).
   Join a real party to confirm actual markers resize and stay within the minimap.
4. Try None/Glow/Slow flash and every color mode. Changing away from flash must
   stop animation. Compass names remain class-colored; map hover uses chosen color.
5. Open/close the menu by button, Done, X and Escape. Open each dropdown twice;
   choosing an item closes it. Dropdowns should fit at Tony's UI scale.
6. Drag the border button, including hiding the minimap while dragging. Verify
   dragging stops and the button remains clickable. Reload: settings/position persist.
7. Reset defaults: person, 20 minimap, 24 world, None, Class colors, default position.
8. Party/zone changes, off/demo, map hiding and pin reuse must clear old markers,
   stop hidden animation and resume the selected effect when shown again.

All 12 Lua 5.1 suites pass locally. Native artwork/UI/combat behavior still needs
Tony's client; mocked UI tests do not establish native visual compatibility.

# Verification

## Remote member labels (0.5.1, client verification pending)

1. Run `/reload` and `/gcompass status`, with demo off and the member still on
   another continent. Confirm version 0.5.2 and a name/continent label when the
   client exposes map ancestry, or Different world area for known world-ID mismatch.
2. Hover the strip to read the full message if long names or multiple members clip.
3. Return to the same world area and confirm normal direction/distance resumes.
4. Disconnect that member: unknown/offline must not retain a continent claim.

Local Lua regressions cover these decisions; native API returns still need Tony.

## Compact horizontal strip (0.5.0, client verification pending)

Restart WoW for the new Layout.lua load order, verify the 0.5.0 loaded notice,
then use `/gcompass demo reset`. A/B/C must sit on one horizontal bearing line,
with all names on the same name row and all distances on the same distance row.
The strip should occupy much less height than the old panel. Character turning
and walking must still update positions/distances. Check at Tony's actual UI scale.

Hover a member position to see its full name and distance. With two real members
on nearly the same bearing, verify labels do not stack vertically or collide:
one may be suppressed while every bearing tick remains at its exact location.
Hover the shared position to see both identities. Long names should stay on one
line with full text in hover. Move the cursor along the strip, then off it and
toggle off; ensure the tooltip updates and dismisses. Check empty, behind-only,
paused, demo and live states without a large persistent status area.

The new regression assertion failed against 0.4.1 because member label Y positions
differed. It passes after removing the row-stagger formula. Layout tests cover
non-overlap, center priority, deterministic ties and crowded raid labels while
preserving every actual bearing. UI doubles do not prove native font clipping,
mouse behavior or final appearance; those remain manual checks.

## Local checks

From the project root:

```powershell
python scripts/check_structure.py
python -m pip install --target .test-tools -r requirements-dev.txt
python scripts/run_tests.py
python scripts/build_zip.py
```

The Python check validates required files, interface number, TOC references,
load order, and orphan addon Lua files. It does **not** parse or execute Lua.
The test runner uses Lupa's Lua 5.1 runtime in `.test-tools`; this is development
tooling only. Alternatively, run each `tests/*_test.lua` with standalone Lua 5.1.
The suites cover bearing math, missing/invalid/secret-marked coordinates,
offline members, party/raid roster changes, restriction guards, slash commands,
demo display, and marker clearing. UI tests use API doubles; secret handling tests
use a detectable placeholder, not actual opaque WoW values. They cannot verify
native restrictions or rendering. Packaging checks ZIP integrity, exact runtime
paths, and byte-for-byte agreement with source. ZIP creation refuses overwrites.
The map suites also validate normalized-map bounds, offline/secret/nil map data,
late world-map loading, pin reuse/removal, minimap rotation and zoom, and marker
corner safety. The XML check verifies syntax and the template declaration; it
does not replace the client's XML loader.

## Classic Hardcore 1.15.9 startup and moving demo check (0.4.0)

Tony reported build 70003/interface 11509. Version 0.2.0 was listed out of date,
and `/gcompass demo` was not recognized. No Lua error or loader-reason output was
captured. This establishes a missing command and an interface mismatch, not a
complete diagnosis of the native loader failure.

1. Follow the Classic installation instructions in README. Fully exit/restart
   the game after replacing the addon with 0.4.0; verify the manifest/version,
   `Compat.lua`, and `Demo.lua` are present in the actual game folder.
2. Check that the out-of-date warning clears and `Group Compass 0.4.0 loaded`
   appears in chat. Confirm `/gcompass demo` displays three simulated sample labels
   without a party, and `/gcompass status` reports build 70003/interface 11509.
   A starts left, B ahead, and C right, at roughly 25/40/60 yards. Turn the
   character (not just the camera) and verify labels move. Walk toward B's original
   location and verify its distance decreases. Turn away: it hides behind you.
   `/gcompass demo reset` should reseed the initial arrangement around your current
   location/facing, even if demo was off. `off`/`on` should retain the same anchors.
   Combat and instances should not automatically pause demo. Unavailable position
   data clears labels; resume the same locations when readable again in the same
   world coordinate space. A different world-space ID should reseed safely.
3. If loading fails, run the loader diagnostics in README and capture any Lua
   error text after enabling `/console scriptErrors 1` and restarting. The console
   command itself normally produces no chat confirmation.
4. With another grouped player, run the live map/compass checklist below. For
   Classic minimap testing, check each zoom level and indoor/outdoor transitions.
   The compatibility fallback temporarily probes and restores native zoom only
   when the two zoom settings are equal; verify the chosen zoom stays unchanged
   and badges align with native dots. Minimap replacements need separate checks.

Local startup tests execute every TOC Lua file with Classic-style API doubles,
verify command registration and metadata through the legacy API, and exercise
the demo with modern-only globals absent. The manifest check initially failed
against 0.2.0 because interface 11509 was missing. Radius tests cover native API
preference, Classic outdoor/indoor tables, probe restoration/caching, and reentry.
These checks do not execute the native TOC/XML loader or establish live support.

## Required live client checks (Classic and Forever, not yet completed)

Record `/dump GetBuildInfo()` and the date with each test result. Enable Lua
errors with `/console scriptErrors 1` while testing and record any errors.

1. Install exactly as README describes. Confirm the addon appears and loads
   without errors. While solo, the strip should say no locatable members.
2. Run `/gcompass demo`: three labeled sample markers appear. Toggle it off to
   restore live mode. Test `off` and `on` and the alternate slash command. Demo
   should also show the display if it was hidden. Run `/gcompass status`, and
   record its build and live tracking output alongside the manual results.
3. Join a party with one nearby member outdoors, out of combat. Face them:
   their marker should be near the center and distance should decrease on approach.
4. Face north with a member north, east, west, then south: expect center, right
   edge, left edge, then hidden behind. Repeat while facing west. Confirm angles
   near north wrap smoothly instead of jumping across the display.
5. Rotate only the camera: the compass should stay character-relative. Turn the
   character: the compass should respond within approximately 0.1 seconds.
6. Move across zone boundaries, to another floor/phase, and beyond loading range;
   disconnect one member. Confirm no stale markers or invented bearings. Note
   whether the client actually returns nil, zeros, or otherwise unusable data.
7. Join/leave party, convert to raid, and leave raid. Verify no self marker and
   no leftover markers after roster changes. Check overlapping labels in a raid.
8. Enter combat and instances (dungeon, raid, battleground/arena if available).
   Live markers should continue while valid coordinates are available. If the client
   withholds coordinates, affected markers clear and recover when data returns.
   No blanket combat/instance paused message should appear. Demo remains synthetic.
9. `/reload` and restart the client: verify loading and command registration.
   The prototype intentionally resets enabled/demo state; no settings are saved.

## Additional map/minimap checks for 0.2.0 (not yet performed)

1. Start with the world map closed, then open it after the addon has loaded.
   Confirm no XML/mixin errors and one custom numbered pin per locatable party
   member. Hover for the member name. Match its number/color to the compass.
2. Pan/zoom the world map, select another zone, change floors, and reopen it.
   Pins must follow the displayed map coordinates, disappear where data is nil,
   and return without duplicating. No native dots should be removed.
3. Move a party member north/east/south/west of the player and compare the
   minimap badges to native group dots. Change minimap zoom and enable/disable
   the standard rotating minimap. Check cardinal alignment after turning.
4. Move beyond minimap view range while remaining locatable. The badge should
   stay inside the edge, become translucent, and describe the inset edge on hover.
   Verify its direction instead of interpreting it as an exact nearby location.
5. Hover a moving member's minimap badge: name/distance should update without
   repeatedly dismissing the tooltip. Move away and check tooltip dismissal.
6. Leave party, disconnect a member, enter combat/an instance, and run `off`.
   Roster loss, disconnect and `off` clear affected markers. Combat/instances alone
   must not clear them; missing coordinates still do. Turn `on` to restore live
   tracking. Native markers should retain their normal behavior.
7. Convert to raid: custom world-map pins clear (party-only API), while locatable
   raid members remain eligible for compass/minimap badges. Return to party and
   verify world-map pins resume.
8. Toggle demo on: all custom map markers clear and only synthetic compass
   labels remain. Toggle demo off and verify real map markers return.
9. If using a minimap replacement, verify anchoring, clipping, scaling, and mouse
   interaction separately. Default round minimap compatibility is the first target;
   overlap between badges and collisions with other addons are not solved yet.

## Class-color defaults (0.4.1)

Join a party with known classes and verify each real member's compass name,
world-map badge, minimap badge, and tooltip name use that class's standard color.
Member names must remain readable. Class colors are preferred through the modern
API, with the Classic global color table supported as well. Missing, nil, secret,
or invalid class/color data uses a slot-color fallback. Demo A/B/C are synthetic
members and keep their sample palette, so demo cannot establish real class lookup.
Local tests cover class/name data across tracking views and tooltip color; native
class lookup still needs the grouped-player check.

Do not mark unavailable scenarios as passing. Record client restrictions and
exact symptoms in PROJECT_STATUS.md before expanding supported contexts.
