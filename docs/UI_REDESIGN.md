# Settings and navigation redesign — November 22, 2026

## November23 — route-list hierarchy and empty states0.13.3

The old renderer treated every non-action line as a gold title/divider, so No
party members resembled another section. Use explicit heading/action/empty kinds:
left-aligned gold headings and counts, native action buttons, indented neutral
gray empty text without a button or separator. Larger window/title improve reading;
flat destination access, tooltips, footer, bounded scrolling and pooled rows remain.

Research: Blizzard's own
[Forever menu implementation guide](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua)
separates titles, buttons, dividers and spacers. Google's
[empty-state guidance](https://m1.material.io/patterns/empty-states.html)
recommends neutral, non-actionable messaging. Apply that visual hierarchy to the
existing cross-client list instead of replacing its working route integration or
introducing a second menu framework. Tests cover empty/populated transitions,
no-divider empty rows, fonts/alignment, unchanged actions and large-list scrolling.
Native UI appearance remains a manual check.

## Checkpoint before implementation

Reviewed all 18 outstanding files for legitimacy, temporary artifacts and credential
patterns. None found. All 21 Lua suites plus the no-module startup replay,
structure and diff checks pass. Preserved everything as `2336a76` and pushed
main (including earlier local `904d057`). GitHub and local main synchronized
before any redesign edits. Native threat behavior remains partially verified.

## Research and layout decision

Use one window with five permanently visible **icon + text categories on the
left**: Compass, Markers, Waypoints & help, Threat awareness, Other addons.
Content changes on the right; selection is highlighted. Pages scroll independently.
Use Blizzard buttons, fonts, checkboxes, scroll frames, Escape and a common Done.

| Pattern | Assessment for this addon |
| --- | --- |
| Five top tabs | Fits poorly in the current 430px window; long names compete with content and future threat sections. Avoid stacked/wrapping tabs. |
| Icon-only vertical strip | Compact, but unfamiliar icons require hover/guesswork. Keep text labels beside icons. |
| Flat left category list | Chosen: all five destinations stay visible, long names fit, and content can grow vertically. |
| Expandable tree | Unnecessary hierarchy for five peer pages; would reintroduce extra clicks. Reserve for substantial future nesting. |

Blizzard's [Forever SettingsPanel XML](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_SettingsPanel.xml)
uses a left category list and right content container in its 920x724 settings
window. Our compact shared shell follows that established layout, while retaining
Classic-compatible templates rather than requiring the newer Settings framework.
[NN/g tab guidance](https://www.nngroup.com/articles/tabs-used-right/)
supports visible choices, a clear selected state and an associated content panel;
[its icon research](https://www.nngroup.com/articles/icon-usability/)
supports explicit text labels. This is a design recommendation, not an official
Blizzard requirement for custom addon windows.

## This implementation phase

- Flatten right-click navigation: guide action, Party members heading and direct
  member rows, TomTom waypoints heading and direct point rows, route controls.
  No category drilldown or Back button. Disabled destinations retain explanations.
  Size to ordinary lists; scroll only when an unusually large roster/list requires it.
- Put target-mob symbol/color/size/preview inline on Markers alongside the other
  marker controls. Remove the obsolete Customize popup and handler.
- Host waypoint management and threat controls inside the shared window. Keep
  their existing save/edit/navigation and threat settings behavior. Their slash
  commands select the corresponding shared page. The separate waypoint editor
  remains for editing a specific saved point; that is not the target-mob popup.
- Move Open world map, TomTom settings and route-settings shortcuts out of the
  waypoint page into Other addons. Preserve the existing map-open action.
- Keep settings and waypoint ownership, providers, route APIs and saved formats
  unchanged. The removable threat module supplies its own hosted page.

## Requested threat additions — documented next phase, not this UI refactor

1. Configurable audible threat alarm: selectable built-in sound, on/off and
   repeat/cooldown behavior. Proposed trigger is a newly confirmed attacker;
   whether to also alarm on entering the red band needs a product decision.
2. Action-bar/buff-style strip of visible players and/or mobs **targeting you**,
   with type filters, configurable icon size and personal display. This does not
   expose another player's private focus selection. Secret targeting can drive
   native visual alpha, but cannot be read to filter/sort/count targets or trigger
   an addon alarm. Do not claim a complete attacker list beyond available plates.
3. Per-distance-band appearance: glow color/intensity, flash speed and icon size
   for close/red, middle/yellow and far/green. Reuse Red within / Yellow up to,
   define a separate unknown-distance appearance, and preserve targeting meaning.
   Record whether targeting-you overrides band color before implementing colors.
4. Native constraints: secret inputs cannot drive protected size/scale/animation
   methods. Existing fixed-size layers and native alpha/color selection are the
   supported starting point. Audible alerts require a publicly usable trigger;
   no hidden-data extraction, secret-dependent branching or provider patch.

Current defaults remain 15/30 yd and the existing size/glow/flash behavior. New
alarms, attacker strip and per-band controls are not shipped by the page migration.
They need their own implementation/regression/native acceptance pass after this
navigation foundation. Do not put inactive controls into the user flow.

## Verification

Offline: existing regression suites; shared page navigation/selection and reuse,
inline target controls, moved links, provider-page entry points, no-module startup,
flat target selection and missing/combat provider explanations. Compile Lua,
check structure/ZIP bytes and review the final diff before installation.

Forever: /reload; verify the shared shell stays visible on every category; test
scrolling and dropdown dismissal; waypoint paste/save/edit/navigation and reload
persistence; inline target preview; threat controls; direct right-click destinations;
Other addons links; Escape/Done and small-screen fit. Native appearance stays open
until Tony checks it. No other addon or live SavedVariables file is edited.

## Implementation result — 0.12.0

Implemented this UI phase with no new runtime files or dependencies. The shell
is 780x700 and scales down to the available UIParent dimensions. Real hosted-page
composition, optional-module removal, repeated entry/reuse and small-screen fit
are tested. Flat-menu coverage includes long lists, shrinking lists and recycled
rows. Existing waypoint and native-secret threat regressions remain in the suite.

All 21 suites plus no-module startup, 42 Lua 5.1 compile checks, structure/ZIP
source checks and whitespace checks pass. Prior installed 0.11.29 was verified
before replacement; all 33 Forever GC files now match 0.12.0 source/archive.
Only TOC and four changed Lua files were written. Native layout/input/handoffs
and waypoint persistence still require the live checks above. Existing threat
native checks remain open. No other addon or SavedVariables was edited.

Only the prerequisite checkpoint2336a76 was pushed. The subsequent UI work is
local/uncommitted. All future threat requests remain documented, unimplemented
work; no inactive alarm/list/per-band controls were added.
