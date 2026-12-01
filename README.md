# BlizzVision for WoW Classic Era/Hardcore and Forever

**Readable waypoint rows:** one left-aligned name/location line with
Edit, Navigate and Remove directly below. All saved rows are inline; only the
main options page scrolls. **Add waypoints** groups the creation fields
and Keep after arrival. **Saved waypoints** groups the other-addon filter and list;
its explanation identifies that it filters our list, compass and quick menu.
Permanent locations also use a single name/coordinates line with controls below.

**Keep after arrival:** in **Waypoints & help**, check **Keep after arrival
(remove manually)** before **Add Waypoint** or **Save my location**. The point
survives reaching it and reload; remove it manually when finished. Unchecked
uses TomTom's normal arrival removal. Existing BlizzVision points at the exact
same name/location can be converted by adding again with the checkbox checked.
The command equivalent is `/blizzvision waypoint keep Arathi Highlands 27.1 58.8 Deneb Walker - First Aid Books`.

**0.14.8 waypoint management:** the quick menu has **Manage waypoints**, which
opens **Waypoints & help**. **Recalculate this route** retries the active destination;
**Clear waypoint route** stops only our active route without deleting saved points.
Permanent locations are always listed on the waypoint page with a checkbox for
quick-menu visibility and a **Navigate** button that also works when unchecked.

**Waypoint visibility:** under **Waypoints & help** or at the bottom of the
quick waypoint menu, check **Show waypoints from other addons** to restore
addon-managed TomTom points in our list, compass and
right-click menu. Default off, saved per character. Nothing is deleted or stopped;
shown managed points identify their owning addon. Your own points and Permanent
waypoints are unaffected.

**Permanent waypoints:** cyan icon left-click > **Waypoints & help**, then scroll
to **Permanent waypoints** below the saved TomTom list.
Choose individual entries, **Select all**, or **None** from 107 built-in Forever
destinations: Stormwind, Ironforge and 105 class/profession/support trainers.
Checked locations appear in their own right-click section; click one for its
golden path. Choices start empty and persist per character. No TomTom points are
created, and unchecking does not cancel an active route. Shortest Path supplies
routing. [Catalog, sources and checks](docs/PERMANENT_WAYPOINTS.md).

**0.13.1 — renamed to BlizzVision:** a visibility toolkit for hard-to-see game
information: compass/navigation, markers, threat awareness and Efficiency Alerts.
Open **`/blizzvision`** or left-click the cyan minimap icon. AddOns, the options
heading, launcher label/tooltips and messages now use the new name.

Existing `/gcompass`, `/groupcompass`, `/gcthreat` and `/gcefficiency` commands,
saved preferences, waypoints, minimap placement and route integration are retained.
The installed folder/TOC and SavedVariables keep the internal **GroupCompass**
identity for compatibility. Install only the packaged **GroupCompass** folder;
BlizzVision is its displayed name. Do not install a second copy under another
folder. The release archive is **BlizzVision-0.14.8.zip**.

**0.13.8 PvP icon retry:** unresolved player/class metadata is retried on the
existing class-icon driver, so late data can draw a badge without selecting that
player or receiving another event. Retries stop on resolution/removal/disable.
Red/yellow tint, glow and flash rules are unchanged. Native target-only symptoms
still need a live retest. `/gcthreat status` now includes the class-icon scan,
nameplate CVars and target-presence state in the same saved report.

**0.13.7 live warning editor:** Threat awareness > Hunter > **Edit warning** keeps
an on-screen preview visible until **Done**. Drag its blue outline to position it;
change **Warning text size** to resize live. **Warning color...** opens WoW's
native color picker with live updates; Cancel restores the original color. No
RGB or X/Y sliders, and no timed preview/retest loop.

**Warning duration** (1–30s; default5s) keeps the real text readable after the last
confirmed threat signal. Continued threat refreshes it; leaving Cheetah, death or
warning/module OFF clears it immediately. This does not repeat sounds from old
threat. Sound dropdown and independent sound-repeat controls remain unchanged.

The warning sound dropdown and Test sound remain available. Real alerts retain
foreground text, shadow, font fallback and `/gcthreat status` display diagnostics.
Live gameplay/appearance confirmation is still required.

**0.13.3:** right-click targets now use left-aligned headings with counts and
indented gray empty messages. Only destinations/actions get buttons. No empty
message gets a heading divider. Direct access, routing and scrolling are unchanged.

Efficiency icons are **dark gray when inactive** and **colored when active**, with
remaining buff time on the icon. The sleeping bag uses its actual client item icon.
Stealth/Shadowmeld and campfire/tent benefits are excluded.

**Hunter Cheetah alarm:** cyan icon > **Threat awareness**, scroll to **Hunter:
Cheetah stun-risk warning**. Configure warning on/off, sound/mute/preview, repeat
interval (0 = once per threat), message, live text size, drag position and native color picker.
Default: red **Stun Risk Toggle out of Cheetah**, raid-warning sound,10s repeats.
Requires confirmed active Cheetah and readable aggro/engaged targeting. Secret PvP
or dungeon data cannot trigger the alarm. No automatic casting/aspect switching.
`/gcthreat status` reports its latest gate/reason; `/reload` saves the diagnostic.

**Efficiency Alerts:** a compact action-style bar with racial abilities,
weapon buffs, XP/rest reminders and focused class upkeep. Hunters get one current
aspect indicator; paladins get one seal indicator. Other classes get their key
upkeep buffs. No Feign Death, combat rotation, cast bars or campfire benefits.

Open **cyan icon > Efficiency Alerts** or `/gcefficiency`. Toggle each group,
change **Icon size** (20–48) and **Bar width** (280–1000). **Move bar** closes
settings; drag the bar title and click **Done** on the bar. The options window
can also be dragged by its heading. Preferences and bar position persist.

Native small action-button art shows checked active icons, gray inactive icons,
cooldown swipes, green buff timers and stack counts. No constant tracker lists or
ON/OFF/CD labels. Hover for details: **!** = missing, **?** = unknown. A combined
aspect/seal indicator shows the active choice; change it using your normal action
bar. Single-spell and racial buttons retain their prepared secure self-cast clicks.
No automatic casting; layout changes wait until combat ends.

Food XP, sleeping-bag stacks and rested XP remain; campfire/tent reminders are
removed. Some XP names are English-only; unreadable state stays unknown. Native
appearance and per-class coverage need in-game acceptance. See
[Efficiency Alerts](docs/EFFICIENCY_ALERTS.md) and [tests](docs/TESTING.md).
`/gcefficiency status` saves a diagnostic on reload/logout. No new dependency.

**0.12.0 shared settings:** left-click the cyan icon or `/blizzvision options`.
Use the persistent left-side pages: **Compass**, **Markers**, **Waypoints & help**,
**Threat awareness**, **Other addons**. Targeted-mob symbol/color/size controls
are inline on Markers. Waypoints and threat settings now stay in this window;
`/gcthreat` selects its page. Right-click the icon to see members and TomTom
points directly under headings, with no category drilldown. Long lists scroll.
TomTom settings, Shortest Path settings and route diagnostics live in Other addons.
The world-map shortcut was removed; open the map with your normal map key.
[Design, research and requested threat additions](docs/UI_REDESIGN.md).
Existing threat behavior is preserved; alarms, an attacker strip and per-distance
appearance controls are documented next-phase work, not part of this release.

**0.11.29 faster flash:** close red icons now switch bright/dim every 0.2s,
twice the previous speed (one cycle every 0.4s). Targeting, size, distance limits,
glow and the saved flash toggle are unchanged. Reload to load the update.

**0.11.28 red-icon size and flash:** targeting-you icons grow from 32 to 38 UI
pixels. They flash gently when the known distance bracket is entirely inside
**Red within** (15 yd by default). Distant/unknown ranges stay steady; yellow
icons keep their normal size. GC icon > **Threat awareness...** has a default-on
**Flash red icons at close range** toggle. Glow remains independent. Reload and
test the new appearance in Forever; distance is not enemy spell-range knowledge.

**0.11.27 targeting color:** the saved threat capture reports restricted target
data. Enemy icons can now forward that opaque result to WoW's native color APIs
for yellow/red tint and glow intensity. No target identity is read or saved.
Missing/failed APIs stay yellow. The report adds seen/skipped plates and native
target-icon counts. Reload and verify an enemy selecting/clearing you in a BG;
native targeting colors remain unconfirmed. The glow stays steady, without flash.

**0.11.26 restricted PvP class icons:** the Warsong Gulch capture found four
enemy plates rejected because their class data was secret. Enemy badges now
pass that value through Blizzard's class-atlas helper directly to the native
texture renderer. No class identity is extracted or stored. `/blizzvision status`
counts **native class icons**. Party icons and threat behavior are unchanged.

**Native result, November 19:** Tony confirms the enemy class icons now work
after 0.11.26. Glow/target transitions and distance accuracy remain separate checks.

**0.11.25 nameplate scanning:** icon and threat scans now visit every entry in
WoW's nameplate collection, including entries after a gap. Regression tests
reproduce the old missing-enemy behavior. The BG case still needs a live retest.

**0.11.24 PvP appearance:** yellow enemy class-icon border and soft halo, red
on confirmed targeting. A separate green/yellow/red distance bar has saved
**Red within** and **Yellow up to** sliders under **Threat awareness...**.
Defaults are 15/30 yd, with gray for unknown range. The old distance pulse is
replaced by this bar. Targeting/glow and distance verification remain open.

**0.11.23 class-icon diagnostics:** `/blizzvision status` now prints **Class icons**
and **Icon scan** lines showing the mode, live enemy-nameplate CVar, drawn/visible
counts, missing textures, and skip reasons for troubleshooting.

**0.11.22 aggro display above NPCs:** the bar and text sit above the creature's
name and health bar, leaving cast bars below. Player class icons keep their place.

**0.11.20 linked threat settings:** left-click the cyan GC minimap icon, then
**Threat awareness** in the left-side page list. All categories remain visible;
`/gcthreat` selects this page in the same window. The older separate popup and
Back button were replaced in 0.12.0.

**Optional threat experiment:** adds enemy distance brackets,
estimated NPC aggro clearance, and effects on existing PvP class icons.
Disable everything immediately with `/gcthreat off`. See [limits, testing and
clean removal](docs/THREAT_AWARENESS.md). Native Forever verification is pending.

**0.11.7 options:** cyan icon > Markers; party class icons are the first setting,
separated from map appearance controls by a divider. Use /reload after updating.

**0.11.6 party class icons:** default-on personal badges above visible group nameplates.
Toggle: cyan icon > Markers > Class icons above party/raid members.
Friendly nameplates (Shift+V) and client permission required; native check pending.
[Setup and verification](docs/PARTY_CLASS_ICONS_0.11.6.md).

**0.11.5 minimap help fix:** uses the standard shared LibDBIcon launcher when
available, so Leatrix's button group retains our left/right-click help. Existing
positions migrate; standalone fallback remains. [Checks and setup](docs/LAUNCHER_COMPAT_0.11.5.md).


**0.11.2 menu help:** right-click shows navigation choices with hover explanations;
settings/report links are under **Options > Other addons**. **Resume RestedXP guide...**
opens native controls; finish with **Guidance > Resume guide**. Recalculate/Stop
appear only for our applicable route. See [menu help](docs/MENU_HELP_0.11.2.md).


**0.11.1 Elsewhere line:** remote members and TomTom waypoints appear below the
compass even while local markers are visible. Toggle **Show Elsewhere line** in
**Options > Compass**; it defaults on. Hover for names when the row summarizes.
See [setup and checks](docs/ELSEWHERE_0.11.1.md).


**0.11.0 unified bar:** TomTom points stay on the strip; destinations selected
through our menu gain `[Route]`. Enable Shortest Path > Follow RestedXP guides
and Resume guide for an automatically updated `[RXP]` marker. See
[setup and limits](docs/UNIFIED_COMPASS_0.11.0.md). These are destination bearings;
next bends and native Alt-click journeys are not exposed by the stock API.

**Which arrow is ours?** Our display is the horizontal compass strip. The blue
Step arrow is RestedXP; the gold name/distance arrow is TomTom. Shortest Path
draws the travel route. Selecting a member in our menu changes that route while
the other arrows keep their own targets. See [the simple navigation guide](docs/NAVIGATION_GUIDE.md).

**November 3 launch target:** Forever with its unmodified CurseForge addons.
Current installed Shortest Path v1.22.18 API and TomTom v4.3.13 composition pass;
the private Hardcore provider still has a v1.22.9 base and is only a test aid.
See [the launch checklist](docs/FOREVER_LAUNCH_CHECKLIST.md) for exact versions,
offline checks and the remaining native tests. The0.11.0 build adds unified destination markers; native Forever acceptance is still pending.

An experimental addon inspired by Enshrouded's group direction indicator. Turn
your **character** toward a group member and their name moves toward the center
of a compass strip near the top of the screen. The strip shows locatable members
within 90 degrees to either side of your character, with approximate horizontal
distance in yards. Members behind you are omitted; turning around reveals them.

N, E, S and W slide across the same angular scale as you turn your character.
They remain visible while solo, in their own row within the compact strip.
Open /blizzvision options > Compass for saved width, height and text-size sliders.
Defaults remain 620 by 46 with size 10 text. Width is 320–1200 UI pixels, height
40–160 and text 8–20. The height minimum rises with text size so rows fit.

Version 0.2.0 also adds **world-map party pins** and **minimap group badges**.
Each real member uses their class color by default across all three views, with
their name on the compass and in map/minimap hover labels. Numbers follow group
slots and can change when the roster is reordered. If a class/color is unavailable,
the display falls back to a slot color. Demo members use clearly synthetic colors.

**Status:** prototype targeting Classic Era/Hardcore 1.15.9 (interface 11509)
and Forever (interface 16001). Neither client has a completed live test. Outdoor tracking is
plausible from the exposed APIs; full camera-relative behavior and unrestricted
dungeon/raid tracking are not promised. Read [feasibility](docs/FEASIBILITY.md)
before treating the prototype as a supported addon.

## Install and use

1. Copy the `GroupCompass` folder into your client's `Interface/AddOns`.
   The final path must be `Interface/AddOns/GroupCompass/GroupCompass.toc`.
   Copy the addon folder, not this entire project.
2. Fully restart the client after installing or updating the manifest. Enable
   BlizzVision in AddOns. You should see `BlizzVision 0.14.8 loaded` in chat.
3. Use `/blizzvision demo` to toggle simulated members, even while solo. They stay
   at fixed world locations, so turning your character moves their labels and
   walking changes the distances. `/blizzvision demo reset` places new samples.
4. Turn demo off and join a party outdoors to try live tracking.
5. `/blizzvision off` hides the display; `/blizzvision on` shows it again.
   `/groupcompass` is an alternate command.
6. `/blizzvision status` prints the client build, display state, and tracking results.
   It shows how many members were located by `UnitPosition` or the map fallback
   and the first reason a fallback failed. `/reload` or logging out writes the
   latest report to the character's `SavedVariables/GroupCompass.lua` file.

Running `demo` while hidden shows the display. Roster, zone, and combat events
refresh markers immediately, alongside the regular 0.1-second updates.

## Target marker

BlizzVision shows a personal marker above the visible enemy nameplate of the
attackable mob you target. Press `V` to turn on enemy nameplates if needed.
Under **BlizzVision → Markers**, use **Marker above targeted mob** to toggle it
and the inline **Symbol**, **Color**, and **Size** controls below it. Changes apply immediately
and are saved. The default is a 15 px cyan diamond.

## PvP enemy class icons

When nameplate class icons are enabled, BlizzVision automatically switches
from party icons to yellow-outlined enemy class icons in battlegrounds, arenas,
and while you are PvP-flagged outdoors. Press **V** if enemy nameplates are
hidden. Enemy badges are 32 px, compared with 26 px for party badges.
The optional threat module adds the halo and changes the border/halo to red
when targeting you is confirmed. Unknown targeting stays yellow and is labeled.

To keep party icons during PvP, turn off **Auto-switch to enemy class icons
in PvP** under **BlizzVision → Markers**. The option defaults on and
persists across reloads. Icons require visible nameplates and class data
available to addons.

## Map and minimap markers

Right-click the cyan minimap button to open **Golden path targets**, with
**Reload UI** beside **Done**. Left-click to open options. Select a TomTom
waypoint or member to request a route through the
public API of Shortest Path Forever (version 1 or 2). Members and saved points
are visible directly beneath headings; long lists scroll. Both remain listed when
routing is unavailable. Hover over a marked row to see why a route is unavailable.
Members are current-location snapshots: reselect after they move. Retry resubmits
our current target; Stop cancels only our route. For other journeys use Shortest
Path's controls. Its automatic guide/arrow followers stay as configured there.

Our left- and right-click menus have no RestedXP-specific shortcuts. Configure
guide following directly in Shortest Path (`/path`): Guidance >
Follow RestedXP guides, then RestedXP guide > Resume guide. The upstream API has
no one-click guide-resume or next-turn getter. Use Shortest Path's native arrow/
compass for turns; our bar continues to show members and TomTom destinations.

**Blizzard tracked quest** uses the selected Blizzard quest's destination only
when this client exposes it. That lookup is absent on the tested Hardcore build;
TomTom/RestedXP routing does not depend on it. Starred choices explain the limit.

Alt + right-click saves a TomTom point. Select its name in our target menu to
request the golden route; no second map click is needed. A yellow dot and an
accepted request do not prove a walking path was found. If lines disappear, use
Route report (/path report) and preserve the failed state for diagnosis. The
reported intermittent failure now has a privately repaired SPF/OpenMap projection
bug (hc-test.8); native retest remains open. No GC support API was added, and the
original Forever addon is unchanged. See docs/PROJECT_STATUS.md.

- Open the world map to see class-colored party icons. Hover a pin for the
  member's name. Pins follow the map currently being viewed and its zoom/pan.
- The minimap shows matching configurable icons for locatable party/raid members.
  Hover for their name and horizontal distance. Badges near or beyond the edge
  stay inside the map border and become slightly translucent as direction cues.
  Minimap zoom and the standard rotate-minimap setting are respected.
- `off` clears all custom markers; `on` restores live views. Disconnected members and unavailable positions clear affected custom pins.
  Combat and instances do not automatically disable tracking.
- Demo mode is compass-only: it clears our map badges instead of putting fake
  party locations onto real maps. Turn demo off to try the live maps.
- Blizzard's own group dots remain in place. Our badges are an additional layer.
  No native tracking settings or other addons' markers are changed.

The world-map API documents party support only, so custom world-map pins are
disabled while in a raid. Compass/minimap raid support is retained. World-map
pins use a separate map-coordinate API and can work when world positions or
character facing are missing. Minimap badges require the compass's usable world
coordinates. These behaviors still need testing in Forever, particularly across
zones, floors, minimap replacements, and client updates. The first minimap layout
targets the default round map; other shapes use a conservative inset ellipse.

The current manifest targets interfaces `11509` and `16001`. Confirm your installed
build with `/dump GetBuildInfo()`; update the manifest only after checking that
build's API compatibility. Appearance settings save between sessions. Group members do not
need this addon installed. No external libraries or addon messages are used.

## Project layout

```text
wow_addons-checkout/
  .gitignore
  README.md
  GroupCompass/                 Copy this folder into Interface/AddOns
    GroupCompass.toc            Metadata and Lua load order
    Compat.lua                  Client metadata and Classic minimap-radius fallback
    Direction.lua               Relative bearing and horizontal distance
    Projection.lua              Minimap pixel offsets, rotation, edge clamping
    Layout.lua                  Single-row label spacing without moving bearings
    Tracking.lua                Group sampling and unavailable-data handling
    Demo.lua                    Fixed simulated world locations for solo testing
    Maps.lua                    World-map pin provider and minimap badges
    Maps.xml                    Virtual world-map pin template
    Core.lua                    Display, update loop, slash commands, demo
  docs/
    FEASIBILITY.md              What can work and what remains unconfirmed
    TESTING.md                  Automated and in-game verification
    PROJECT_STATUS.md           Initial checks, limitations, next steps
  scripts/
    check_structure.py          Dependency-free structure/manifest check
    run_tests.py                Execute all regression suites using Lua 5.1
    build_zip.py                Create and validate an installable ZIP
  requirements-dev.txt          Optional local Lua test runtime
  tests/
    direction_test.lua          Bearing regression cases (Lua 5.1)
    tracking_test.lua           Position availability and restriction checks
    core_test.lua               UI/command logic with a small WoW API double
    projection_test.lua         Minimap geometry and edge safety
    maps_test.lua               Map lifecycle, rotation, tooltip and cleanup checks
    classic_test.lua            Classic manifest and full Lua startup smoke test
    compat_test.lua             Client API differences and minimap radius checks
    demo_test.lua               Turning/walking, world anchors, pause and reset
    layout_test.lua             Single-row spacing, stable label priority, crowding
```

## Development

There is no build step. Edit Lua, copy the addon folder, and use `/reload` in-game.
Run `python scripts/check_structure.py` from this project to check packaging.
Install test tooling locally with
`python -m pip install --target .test-tools -r requirements-dev.txt`, then run
`python scripts/run_tests.py`. The development-only Lupa dependency supplies Lua
5.1; it is not shipped with the addon. A standalone Lua 5.1 interpreter can also
run each `tests/*_test.lua` file directly.
Run `python scripts/build_zip.py` to create `dist/GroupCompass-0.8.0.zip`; it
contains only the installable addon folder and refuses to overwrite an existing
archive. Extract that ZIP into your client's `Interface/AddOns` directory.
See [testing](docs/TESTING.md) for the required client checks and limitations.

## Classic Hardcore installation and first test

Tony's reported client is **1.15.9, build 70003, interface 11509**. Version 0.3.0
adds that interface to the manifest and a Classic minimap-radius fallback.
The previous Forever-only packages were not a verified Classic installation.

1. Exit WoW completely. Extract `dist/GroupCompass-0.8.0.zip` into your active
   Classic installation's `Interface/AddOns` directory (normally under
   `_classic_era_`). Update the existing `GroupCompass` folder with the new files;
   don't put the ZIP or a second nested `GroupCompass` folder inside it.
2. Verify `GroupCompass/GroupCompass.toc` says `## Version: 0.8.0` and
   `## Interface: 11509, 16001`, and that `Compat.lua` is alongside it.
3. Start WoW, enable BlizzVision in AddOns, and log in. Check for the loaded
   message in chat. This build should no longer be out of date on interface 11509.
4. Run `/console scriptErrors 1` (normally no chat confirmation), followed by
   `/blizzvision demo`. Samples A/B/C initially appear left/ahead/right at roughly
   25/40/60 yards. Turn your character, then walk a few steps: bearings/distances
   should change. Camera-only rotation does not move the markers. Samples behind
   you disappear until you turn toward them again. Use `/blizzvision demo reset` to
   place new samples after wandering away. They also reset on world-space changes.
   Demo pauses only when player position/facing is unavailable.
   Run `/blizzvision status` to confirm version 0.8.0, interface 11509, and build 70003.
5. Run `/blizzvision demo` again to return to live mode. Actual party directions
   and map markers need another grouped player, who does not need the addon.

Version 0.4.0 simulates only compass members. It deliberately keeps actual maps
free of invented locations; map/minimap demo views are not implemented. The solo
test validates player movement/facing and compass rendering, not real-party APIs.

## Compact compass strip (0.5.0)

All member bearing ticks share one horizontal line. Names share one row above it;
distances share one row below it. The old three-row stagger is removed. The strip
is 620 by 46 UI units (previously 620 by 130), nearer the top of the screen, with
a subtle background and a center tick for straight ahead. Actual screen pixels
depend on your UI scale. Normal tracking has no large title or status block.

When labels crowd together, the name nearest straight ahead is preferred, with
distance and slot used to break ties. All bearing ticks stay at their true X;
none are shifted into a misleading direction or moved onto another row. Hover
near a bearing to see full class-colored names and distances, including members
whose crowded labels are hidden. Long on-strip names are limited to one line;
their full names remain in the tooltip. Exactly coincident ticks can overlap.
Paused/empty/behind-only states show a message within the same slim strip.

The Enshrouded screenshots guide alignment and visual density. They are design
references, not evidence of new waypoint/quest integration. Final visual polish
and the strip's appearance at Tony's UI scale still need in-game review.

If the loaded message does not appear or `/blizzvision` is unrecognized, run:

```text
/dump (C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded)("GroupCompass")
/dump (C_AddOns and C_AddOns.GetAddOnInfo or GetAddOnInfo)("GroupCompass")
```

Send those results and any Lua error text. An interface mismatch is confirmed
for the old package; the exact reason it failed to load in Tony's running client
was not captured, so the new startup notice and loader diagnostics are important.

Repository: [Dax000ah/wow_addons](https://github.com/Dax000ah/wow_addons).
Tony cloned the empty repository successfully, and the starter files were copied
into this checkout. No files have been staged, committed, or pushed.

## Project memory

Project memory: [Google Drive project](https://drive.google.com/drive/folders/1FVM0eDJx10nSGpy5s0K5zNwy-Xohecab)
and [local offline index](docs/project-memory/00_START_HERE.md). Requirements,
design feedback, active work, test evidence and completed archives live there.
These are dated mirrors, not a background sync service. Google Docs offline use
still requires enabling offline availability in Tony's browser/Drive setup.

## Similar addons

Research on 2026-10-23 found [MateCompass](https://www.curseforge.com/wow/addons/matecompass),
whose author advertises a horizontal compass for up to four party members on
Forever, with names and distances. It is a close existing match to this idea.
[CompassHUD](https://github.com/BelegCufea/CompassHUD) also advertises party/raid
markers and configurable names; its Forever compatibility was not established
in this review. Neither addon was installed or tested here, and no source from
either was copied into BlizzVision.

## Remote members (0.5.1)

Members on a known different continent appear as `Name - Continent` in status
and hover. When only differing world IDs are available, the label says
`Name - Different world area`. Offline or unknown locations remain unavailable.
No cross-continent bearing or distance is invented. `/reload` loads this update.

## Marker options (introduced in 0.6.0)

Click the cyan head-and-shoulders button with a gold rim on the minimap border, or type
`/blizzvision options` (also `/blizzvision`). Drag the button around the border.
The one-page menu saves changes automatically in `GroupCompassDB`:

- Icon: head & shoulders (default), standing person, face, diamond, map pin,
  shield, star, flag, circle or square. Names and member numbers stay in hover.
- Minimap size and world-map size: separate 12–40 sliders with live previews.
- Effect: None (default), Glow, or Slow flash. Hidden/released markers stop flashing.
- Marker colors: Class colors (default), Party colors, Gold, Cyan, Pink or White.
  These settings affect map markers/tooltips; compass names retain class colors.
- Reset defaults; Done; Escape closes the menu. Settings survive reload/restart.

This version adds Settings.lua, MarkerStyle.lua, Options.lua and twelve original
32-bit TGA textures in GroupCompass/Textures. Rebuild artwork with
`python scripts/build_icons.py`; no extra dependency is needed. The full test suite
now includes settings_test.lua, style_test.lua and options_test.lua (12 suites).
Restart WoW fully for the new manifest, SavedVariables and artwork before testing.

## TomTom waypoints

1. **Fully restart WoW** after installing. Enable both TomTom and BlizzVision.
2. Click our cyan minimap button > **Waypoints & help**. Creation instructions and
   TomTom's configured map shortcut are shown there.
3. Press **M**, open a zone and **Alt + right-click** a spot (TomTom's default;
   follow the menu if you configured a different modifier). Or `/way 45 60 Camp`.
4. The TomTom point appears in our list and on the bar automatically. Face toward
   it with your **character**, rather than only rotating the camera. Points behind
   you, in another world or beyond the nearest 20 locatable points are omitted.
5. In **Waypoints & help**, click **Edit** beside the point to set its name and one
   of ten icon textures. Save/Enter commits; Cancel/X/Escape discards edits.
6. **Other addons > TomTom settings** opens its native options for map/minimap theme and size.
   Our main appearance settings continue to affect group-member markers.

### Paste a waypoint

In **Waypoints & help**, the format and an example are shown above the field
below **Save my location**. Paste one line and click **Add Waypoint** or press
**Enter**. Press **Escape** in the field to discard the draft and keep the window
open.

```text
The Barrens 46.3 73.9 Burned Tower
Westfall 37.4 50.7 Burned-Out Remains
46.3 73.9 Burned Tower
```

The `/tway` prefix and the description are optional. Coordinates are percentages
from 0 to 100. Omit the zone to use your current map. For a named map, Group
Compass looks up the zone in WoW's map data. If the name is ambiguous, give the
full zone name, qualify it as `Zone:Parent`, or enter `#mapID` if you know the ID.
TomTom saves the waypoint between sessions. Use **Navigate** beside it when you
want Shortest Path to calculate a route.

Our Edit window fills a gap in TomTom's installed context menu: it has no rename
or individual-icon picker. TomTom's API supports titles, per-map textures and
portraits. **Keep current icon** preserves its current theme/custom texture/portrait;
our custom textures override its theme on that point. They use their original light
artwork; TomTom does not apply our class-color or glow/flash settings to waypoints.

There is one live waypoint store and one set of waypoint map pins, both owned by
TomTom. Existing TomTom points are read automatically; create/remove/profile changes
synchronize through polling. Names and approximate straight-line bearings appear on
our bar. TomTom controls persistence/profile scope, so its save settings matter.
BlizzVision-created points are saved persistently; no party is needed to test.
Old BlizzVision points are imported once without deleting their original records;
confirmed deleted imports do not reappear. Missing TomTom disables waypoint features
with instructions while group tracking remains available.

Waypoints created by another addon remain visible but are read-only in our list;
edit/remove them through their owning addon. Rename uses TomTom's API to create the
renamed point before removing the original, preserving settings and rejecting
collisions. If an existing arrow could not be identified, clear it in TomTom and
retry the rename. Icon-only edits preserve the UID/callback/arrow references.

`/blizzvision waypoint here Camp`, coordinate creation, list and remove commands remain
API wrappers around TomTom. List reports session IDs for `/blizzvision route ID`.
No competing Alt-left-click shortcut, local waypoint CRUD or custom waypoint map
projection/renderer remains. Legacy records are retained solely for import.
Native menu/map behavior still needs in-game confirmation (GC-212).

## Optional route provider (0.8.0)

The saved-waypoint list now offers Navigate, explicit Replace, provider status and
Stop route. /blizzvision route ID requests a route; route replace ID confirms replacing
another journey; route stop cancels only ours; route status reports availability.
Shortest Path Forever API v1 or v2 is optional and supplies the map routes. Without a
compatible provider, waypoints and party tracking keep working and routing is
explicitly unavailable. Do not expect live route planning on unported Hardcore.

The bar can consume the proposed GetGuidance version-1 target as a cyan next-step
marker on the same baseline. Current SPF v1.22.4 does not export this getter; the
original provider-side draft is not installed or upstream-supported. Combat, lost
ownership, invalid/remote target data and inactive guidance clear that marker.
Off/demo and removal of the routed point stop only our route. Active route selection
is session-only; saved points/appearance persist. No fake native navigation APIs.
See docs/CLASSIC_ROUTING_COMPATIBILITY.md for the observed Classic probe, 16-suite
verification, remaining provider/native gates and exact current test steps.

## Empty waypoint list with a golden route

TomTom points and Shortest Path journeys are separate. An active RestedXP guide
can supply a golden route even with no TomTom points. Version 0.9.3 identifies
RestedXP or TomTom ownership through the provider API when known, and offers
**Other addons > Shortest Path settings** in the shared window. `/path` opens
the same native settings. The older waypoint-page shortcut was moved in 0.12.0.

If the status identifies RestedXP and you want only manual waypoint routes,
uncheck Follow RestedXP guides there. This changes Shortest Path's integration,
not RestedXP's guide progress. A different journey source gets its own message.
Deleting a point routed by BlizzVision already cancels that owned route;
removing unrelated TomTom points does not cancel another addon's journey.
