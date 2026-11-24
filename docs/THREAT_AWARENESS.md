# Optional threat-awareness experiment — 0.12.0

##0.13.8 untargeted badge availability

Class badges now retry unresolved nameplate/player/class metadata using their
existing driver, independent of the optional threat module. Already resolved
plates need no continuous class scan. Resolution, disappearance or disabling
icons removes the retry updater. Known NPC/self/group filters and native secret
atlas path remain unchanged; unknown data never qualifies as an enemy.

This repairs a reproduced delayed-data gap; native target-only behavior still
needs confirmation. The reported saved threat capture had0 seen plates and its
base-icon capture was old0.11.25, so it did not establish a current filter failure.
Badge code was byte-identical before this fix across recent releases; tint/glow/
flash functions remain text-identical to0.13.1. No provider or CVar changes.

/gcthreat status now records/prints the base class-icon report, pending count,
nameplateShowEnemies/nameplateShowAll and public target-presence boolean along
with existing threat/display diagnostics. No player identities/secret values saved.

##0.13.7 live color/position editor and warning duration (current)

Cyan icon > Threat awareness > Hunter: Edit warning opens a persistent, silent,
clearly marked preview with blue draggable outline and Done on the warning.
Drag it anywhere on screen; release saves center-relative position. Polling does
not reset the anchor during dragging. The options window remains available for
live text size/color changes; moving its heading can make more room. Done closes
preview without creating aggro. Module OFF also ends editing; an explicitly opened
editor can configure a disabled module. No extra preview timer/driver.

Warning color opens the stock ColorPickerFrame via SetupColorPickerAndShow.
Native selection applies all RGB components together and redraws immediately;
Cancel restores the original color. Size slider opens/updates live preview.
The native picker stays above our preview, whose foreground restores on picker close.
Removed RGB and numeric X/Y sliders and the five-second Test warning flow. Existing
color/size/position settings remain compatible; no provider/profile migration.

Warning duration1–30 seconds (default5) holds text after the most recent confirmed
threat, avoiding rapid disappearance on short or intermittent readable signals.
It refreshes while threat remains confirmed. Hold never creates a new audio alert,
and ends immediately on death, confirmed Cheetah loss, unreadable aspect, warning
OFF or module OFF. Unknown threat can extend no deadline; only the previous real
signal is retained. Repeat sound is a separate setting. Preferences persist.

Native acceptance: drag/color-picker visibility, live resizing, cancel, Done,
reload position/color/duration and world/PvP/dungeon Cheetah warning. Previous
missing-text native issue is still open until Tony confirms; offline tests cannot
establish native visibility. Reportv4 retains preview and duration diagnostics.
This section supersedes older RGB/X/Y/timed-preview instructions below.

##0.13.6 text visibility and preview — native confirmation open

Tony hears the alarm during actual combat but sees no text. Read-only saved
settings inspection found the default nonempty text, red RGB1/.12/.12, size28,
X0/Y180 and warning/sound enabled. No saved-position/color explanation was found;
the precise native cause is not yet confirmed. Do not claim a proven root cause.

The shared renderer now uses FULLSCREEN_DIALOG/framelevel100, explicit text/frame
Show/alpha1, centered natural-height text, shadow and inherited-font fallback when
SetFont fails. Both real alerts and Test warning use it. Test warning is clearly
prefixed Preview, lasts5s and makes no threat/sound; its temporary updater clears
on expiry or module OFF. Real Cheetah/class/threat/death gates remain unchanged.

/gcthreat status reportv4 includes frame/text shown, actual frame visibility,
font-set outcome, native text bounds, configured position/size and preview flag.
A combat alarm alone still cannot establish text visibility. Test the preview,
then actual Cheetah aggro. If missing, capture status while the warning should be
visible and reload to save it; no secret targeting data is inspected or persisted.

Sound choice uses the shared Options dropdown helper rather than a cycling button.
Existing indices1–3 are stable; additional native SOUNDKIT choices are appended
and shown only when supported. Settings windows close their dropdown on page
change/hide. No new file/dependency or external addon/settings modification.

## Hunter Cheetah warning — 0.13.3

Implemented, native acceptance OPEN. In the shared **Threat awareness** page,
scroll to **Hunter: Cheetah stun-risk warning**. Master experiment must be enabled.

- Hunter + confirmed Cheetah + readable threat only. NPC tanking/threat or engaged
  enemy targeting can trigger; target/focus/mouseover/boss tokens support cases
  with no nameplates. Death, aspect/threat loss, warning OFF or module OFF clears it.
- Default red **Stun Risk Toggle out of Cheetah**,28px, centered180px above screen
  center. Editable text (Enter saves, Escape cancels),14–64px size, X/Y and RGB.
- Sound dropdown: the original Raid warning/Ready check/Alarm clock choices,
  plus supported Alarm1/2, whisper, map ping, quest completion/acceptance, level-up,
  battleground ready and raid-boss whisper constants. Unsupported extras are
  omitted, with no guessed IDs or new library. Test sound previews; toggle mutes. Repeat0–60 seconds;0 is once per threat,
  default10. A minimum1s throttle prevents rapid retrigger spam.
- No automatic cancel/cast. Unknown/restricted aura, class, death or threat is
  never treated as confirmed. Native badge tint may work with a secret targeting
  result while this audible/text alarm cannot legally use it. Combat alone is
  insufficient. Native world/PvP/dungeon/boss coverage needs actual-client testing.
- `/gcthreat status` includes the current Cheetah gate; saved report persists on
  reload/logout. No identities or secret values are recorded.

Uses the existing optional module/poller/DB; no new dependency/runtime file or
third-party changes. It remains functional without Efficiency Alerts through the
supported direct player-aura API; when available, reuses its aura/form model.
[Forever aura API](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua)
and [unit threat API](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua)
explicitly document secret/restricted results. Generic attacker-strip/per-distance
appearance requests below are separate pending features, not claimed implemented.

## Shared settings page — November 22

Left-click the cyan icon > **Threat awareness** in the persistent left list, or
use `/gcthreat`. This is now a peer page in the shared Group Compass window;
no separate popup or Back button. Existing module preferences, diagnostics,
enable/disable and native displays are preserved. The file remains optional;
removing it removes just this page and experiment. New alarm/attacker-strip/
per-band appearance requests and feasibility limits are recorded in
[UI_REDESIGN.md](UI_REDESIGN.md); they are not implemented in this UI phase.

## Red-icon size and close-range flashing

Red targeting icons are now 38 UI pixels instead of 32 (class image 34 instead
of 28). Yellow enemies retain the normal size. When the known distance bracket
is wholly within **Red within**, the red class image/border alternates between
full and 35% opacity every 0.2 seconds (one cycle every 0.4 seconds). It stays
visible and the halo stays steady. Version 0.11.29 doubles the previous speed.
Unknown, far, and threshold-crossing brackets do not trigger flashing. This is
an estimated close-distance warning, not an enemy ability-range test.

**Flash red icons at close range** defaults ON under GC icon > Threat awareness.
Turning it OFF keeps the larger red icon steady. Glow OFF affects only the halo;
module OFF clears enlargement/flash and restores ordinary badges. The red-distance
slider controls both the close bar band and the flash threshold, default 15 yd.

The fixed-size larger layer uses native alpha selection from the same targeting
boolean as the color. Lua never reads a secret target or passes it to protected
size/scale/animation controls. Existing polling supplies the public flash phase;
no new timer, handler or animation group is added. Secret class atlases are passed
directly to the enlarged copy's native texture setter. Native appearance still
needs a Forever check, including target changes, reuse and flash OFF persistence.

## 0.11.27 restricted targeting display

The saved report has no Lua errors, 9,365 cumulative restricted results, and
`target of unit: restricted data` as the latest issue. The capture itself had
zero processed plates/effects; it does not establish which units were visible
at that instant. The previous sampler discarded the restricted targeting result.

The new sampler retains it only for native display. Blizzard's
[EvaluateColorFromBoolean and EvaluateColorValueFromBoolean](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurveUtilDocumentation.lua)
select red/yellow RGB and glow alpha without Lua inspecting the boolean. Those
opaque channels go directly to native texture setters and the existing temporary
border override, which survives base-marker refresh and clears when disabled.
The identity/result/channels are never saved in the diagnostic report. Text says
**Target shown by icon** when the native path succeeds; counts still record that
Lua cannot read the target. Unsupported APIs, failed calls and missing results
keep yellow and **Target unknown**. Public targeting keeps its existing YOU label.

The report now separates seen/processed/skipped plates and native target icons
from publicly confirmed targeting. Distance bands, NPC estimates and steady glow
design are unchanged. No flashing animation is added. Native targeting colors
remain open until Tony verifies a real enemy changing targets in Forever.

**November 19 native result:** Tony confirms the missing enemy class icons work
after 0.11.26. This confirms the base badge display only; glow/target transitions,
range behavior and other native cases below remain open.

Version 0.11.26 adds a native display-only path for secret enemy class strings
in the base badge renderer. The 0.11.25 Warsong Gulch capture rejected four
otherwise eligible plates at that step. The module keeps reusing the same badge
for its halo and tint; range and targeting restrictions are unchanged. Base
class rendering is confirmed by Tony; effects still need a BG retest.

In 0.11.25 both class-icon and threat scans visit the entire native nameplate
collection. Gaps no longer hide later enemy entries. Existing color, range,
targeting and restriction rules remain unchanged. The reported BG missing-icon
case is confirmed working after 0.11.26; sparse-table handling is verified offline.

The November 17 prerequisite checkpoint is `904d057`. It preserves all earlier
automatic PvP icon work before this experiment. No push was requested.

In 0.12.0, left-click the cyan GC minimap icon and choose **Threat awareness**
in the persistent left-side category list. `/gcthreat` selects this same page.
The 0.11.20 separate-window/Back arrangement is superseded. The experiment defaults on, with independent
checkboxes for its displays. **Enable experiment** turns the whole module off.
`/gcthreat off` does the same immediately. `/gcthreat on` turns it back on.
The main Group Compass **Reset defaults** does not re-enable this separate module.

In 0.11.22 the NPC aggro bar sits three UI pixels above the visible creature
name, with its text two pixels above the thin bar. When no accessible visible
name region exists, it reserves 18 pixels above the health bar for name/level.
The outer plate is the last fallback. NPC casting does not move the display.
Player distances retain their position below the plate, clearing visible cast
bars and keeping existing overhead class badges unobstructed. Replacing a name
or health region re-anchors the existing view. No other addon's frame is moved.

Configure the NPC aggro estimate, PvP distance bar, distance labels and class-icon
glow with independent checkboxes. The halo is small and centered on the overhead
class icon. It is not a glow on the target's body. Settings apply immediately
and persist across reloads.

**Red within** defaults to 15 yd. **Yellow up to** defaults to 30 yd. Both sliders
use 5–45 yd limits and enforce red below yellow. Green begins beyond the yellow
boundary. The bar is gray when distance is unknown. A range bracket crossing a
boundary stays yellow. Red within also controls the red-icon flash threshold;
the existing NPC aggro model is unchanged.

## Replacing AggroRange or AggroWarning

Neither addon is a dependency. You may disable your existing aggro addon in
WoW's AddOns list and reload to compare this module without overlapping displays.
Keep it installed until native testing confirms the features you need. This
experiment currently has no warning sounds, learned calibration or per-NPC
overrides. It does not replace every feature of AggroWarning. No other addon
was disabled, uninstalled, or modified by this update.

| Display | NPCs in the open world or dungeons | Enemy players outdoors or in PvP |
| --- | --- | --- |
| Distance | A bracket such as `20-25 yd`, `>40 yd`, or `Range unknown` | The same bracket, subject to client restrictions |
| Thin bar | Estimated NPC aggro clearance above the name. Gray when unknown, amber near the estimate, red inside it | Distance band below the plate/cast bar: green beyond the yellow threshold, yellow in the middle or when a bracket crosses a boundary, red when fully within the red threshold |
| `YOU` label | Appears when the unit's readable current target is you | The same check. It cannot reveal their private focus selection |
| Class-icon border and glow | No extra class icon is created | Yellow border/soft halo for enemies; red border/stronger halo when targeting you is confirmed |
| Restricted targeting | No extra class icon is created | WoW chooses the icon color through the native display API; text says **Target shown by icon**. If unavailable, yellow and **Target unknown** |

The icon and bar carry separate information. A nearby enemy targeting someone
else can have a yellow icon and red distance bar. A confirmed enemy targeting
you can have a red icon and green distance bar. Neither determines enemy spell
range, cooldowns, line of sight, talents or readiness.

The old distance-only pulsing ring/animation and legacy flash field were removed
in 0.11.24. The new flashInRange preference applies to red targeting icons only.
The saved old warning distance migrates to the yellow boundary. The red boundary
starts at 15 yd, clamped below yellow if necessary. Obsolete danger/flash fields
are retired after migration. Other settings, saved waypoints and reports remain.

The simple NPC estimate is 20 yd plus the level difference, bounded to 5–45 yd.
It does not model unusual NPCs, scripted pulls, social aggro, talents, or detection
bonuses. Stealth, unknown levels, neutral units, and player-controlled creatures
have no modeled clearance. In-combat NPCs show **In combat** instead. A green
margin remains an estimate and is unsuitable as a guarantee for Hardcore play.

Press **V** for enemy nameplates. The effects reuse Group Compass's existing
PvP badge. Turning off class icons, opting out of the PvP switch, or leaving PvP
also removes the experiment's badge effects. Distance labels can remain visible.
Protected or forbidden nameplates are skipped. The module never bypasses client
restrictions or alters another addon's code, settings, nameplate CVars, or markers.

## Range engine and diagnostics

### No health bar or aggro estimate above a wild creature

The creature's red world name is separate from its overhead nameplate health
bar. Group Compass attaches its display beneath an accessible nameplate and
cannot draw it when the client provides no plate. On November 17, Tony's
screenshot showed a world name without a health bar. Read-only checks found
GroupCompassThreatDB enabled, aggro and distances on, and BetterBlizzPlates in
Simple mode with Enemy off in its saved PvE set. Its installed code maps outdoor
World to PvE in Simple mode. The character's saved maximum plate distance is
41 yd. This is evidence for a settings/range cause, pending live confirmation.
Tony's later Dire Condor screenshot confirms a visible NPC health bar, a distance
bracket and an aggro-clearance estimate. That single native NPC example works.
It does not verify PvP targeting or every remaining native case.

Open `/bbp` → **CVar Control** → **PvE** dropdown and check **Enemy**. Enemy
nameplates can also be toggled with the default **V** binding. Check a nearby
hostile creature within nameplate range. The estimated clearance appears below
its health bar. If the health bar appears without our display, run
`/gcthreat status` while looking at it and provide the output. The module must
also be enabled with Estimated aggro bar and distance labels checked.
No third-party settings or runtime files were changed during this diagnosis.

### Capture a module report

For missing **class icons**, use `/gcompass status` in 0.11.23. Its Class icons
and Icon scan lines describe the base icon renderer, including exact skip
reasons and whether icons were created but hidden or transparent. This uses the
normal marker refresh before capture. Mention if that refresh itself restores
icons. The output is stored in existing per-character GroupCompassTrackingReport
and written on reload/logout. It is separate from the optional glow/distance
module report below. Restricted values are labeled without printing them.

When already loaded, the module uses the public
[LibRangeCheck-3.0 GetRange API](https://github.com/WeakAuras/LibRangeCheck-3.0).
Otherwise it probes supported item ranges directly through WoW's item API.
Item ownership is not required. The fallback waits for readable item data and
requests missing data once per item per session. Nil, secret, inconsistent,
missing, and failed results become unknown. No new required addon dependency
was added. AggroRange and AggroWarning were inspected, and remain unmodified.
The item-range facts are attributed under MIT in the module itself.

Run `/gcthreat status` or click **Diagnostic report** while the problem is visible.
It prints sample counts, known ranges, units targeting you, unknown target counts,
active effects, the range engine, and error/restriction counts. It records the
latest capture in `GroupCompassThreatDB.report`. `/reload` or logout saves it
in the account's `WTF/.../SavedVariables/GroupCompass.lua`. Counts are cumulative
for the session. The latest API error/restriction is retained, without chat spam.
No report is uploaded automatically. A disabled module can still report its off
state without resuming probes.

## Isolation and removal

The experimental events, polling, options, halos, distance bands, and
settings live in **GroupCompass/ThreatAwareness.lua**. The runtime links are
its TOC line, its separate SavedVariables declaration, a guarded options button,
and the `PartyMarkers.GetClassMarker` accessor with a removable enemy-tint override. Routes, TomTom,
RestedXP, compass tracking, main settings, and original icons remain independent.

For immediate rollback, use `/gcthreat off`. This hides every added region,
clears the optional enemy tint, unregisters its events, and removes its update handler. That
preference survives reload. No saved waypoint or main GC setting is deleted.

For a source-level removal, remove the module and its TOC entry. The options
button is conditional and disappears automatically when the module is absent.
For complete cleanup also remove that guarded button, the now-unused accessor,
the `GroupCompassThreatDB` TOC name, and the module's test/structure references.
Stored settings can be left inert. Do not overwrite live SavedVariables files.
The startup regression is also replayed with the module omitted, to check that
the main addon works independently.

## Verification

Offline checks pass for the library and item fallback, unknown/secret/error
results, inconsistent ranges, NPC margins, threshold changes, target changes,
plate removal/reuse, party and protected-plate exclusion, PvP opt-out, original
badge preservation, steady halo reuse, off-state cleanup, diagnostics, popup
controls, and in-memory saved reload. No native range accuracy or PvP targeting
availability is claimed by those tests.

Follow the [native Forever test steps](TESTING.md#threat-awareness-01119--native-forever-verification)
before relying on the experiment. Keep the main addon if any experimental API
is unavailable. Disable the experiment and provide its diagnostic capture.

## November 17 closeout

The 0.11.20 follow-up moves the existing settings entry out of Other addons into
the common footer, adds a Back button, and mentions threat settings in the
minimap hover help. Options.Open ensures that Back opens the main window even
if it was already shown. Existing controls and experimental behavior are unchanged.
Changed in this follow-up are Options.lua, ThreatAwareness.lua, GroupCompass.toc,
tests/options_test.lua, tests/threat_awareness_test.lua, tests/classic_test.lua,
README.md, docs/TESTING.md, docs/PROJECT_STATUS.md, this guide, and the two project
memory start/actions files. Offline checks and install evidence are recorded in
the latest project status. Native button positioning and round-trip use remain open.
All 21 suites, 42 syntax checks, structure validation, ZIP/source comparison and
git diff --check passed. Forever's 33 installed files match the 0.11.20 ZIP.
Fully restart Forever, open the shared footer entry from the GC icon, and use
Back to verify the native menu layout and return action. No new commit or push.

Checkpoint `904d057` is committed locally. Implementation changes remain
uncommitted for native testing. Nothing was pushed. The local project notes
were updated, without a Drive mirror write.

Changed runtime files are **ThreatAwareness.lua** (new), **GroupCompass.toc**,
**PartyMarkers.lua** (read-only marker lookup), and **Options.lua** (optional
settings link). Changed verification files are **tests/threat_awareness_test.lua**
(new), **tests/classic_test.lua**, **tests/options_test.lua**,
**scripts/run_tests.py**, and **scripts/check_structure.py**. Documentation changes
are **README.md**, this new guide, **docs/TESTING.md**, **docs/PROJECT_STATUS.md**,
**docs/project-memory/00_START_HERE.md**, and
**docs/project-memory/03_ACTIONS_AND_TODOS.md**.

Checks actually run and passed are `python scripts/run_tests.py` (21 Lua 5.1
suites plus the no-module startup replay), `python scripts/check_structure.py`,
Lua 5.1 `loadfile` compilation of all 42 source/test files, `git diff --check`,
and `python scripts/build_zip.py` (archive paths, integrity and source bytes).
The reviewed original 32 installed files matched 0.11.18 before installation.
All 33 installed Forever GroupCompass files now match the 0.11.19 ZIP exactly.
No old archive was overwritten. No unrelated addon or SavedVariables file changed.

The remaining priority is the controlled native test above. API exposure,
nameplate positioning, range accuracy and native saved-disk persistence cannot
be established by these offline checks. Disable the module if the first test
does not behave as expected and capture `/gcthreat status` for investigation.
