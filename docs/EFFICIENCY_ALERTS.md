# Efficiency Alerts — November 23, 2026

## Current scope — 0.13.3

A compact action-style readiness bar, not a spellbook or combat HUD. Tony wants
weapons, racials, XP and focused class upkeep. Campfire benefits and the tent
reminder are removed, including their catalog and combined-Camping parsing.
No cast bars, pet HUD, Feign Death, stealth effects or automatic casting.

| Group / class | Indicators |
| --- | --- |
| Racials | Learned active racial abilities; native racial subtext and race fallbacks. Passive racials and Shadowmeld excluded. |
| Hunter | One current aspect, selected from known aspects and actual active aura/form. |
| Paladin | One current seal. No extra aura or blessing trackers. |
| Mage | Intellect and armor (one indicator per family). |
| Priest | Fortitude, Spirit, Shadow Protection, Inner buff. |
| Druid | Mark/Gift, Thorns, Omen of Clarity. |
| Shaman | One shield; weapon imbues belong to weapon enhancements. |
| Warlock | One armor indicator. |
| Warrior | One shout indicator. |
| Rogue | Slice and Dice; poisons belong to weapon enhancements. |
| Weapons | Temporary main/off-hand enhancements: stones, oils, poisons, imbues and any other API-reported coating. Excludes shields, frills, empty slots and permanent enchants. Missing does not prove ownership of a compatible consumable. |
| XP/rest | Food XP boost, sleeping-bag stacks and rested XP pool. Pool details stay in the tooltip; never displayed as a duration. No camp/tent reminder. |

Discover learned ranks by localized spellbook names against explicit class seeds.
Do not supplement with every IsSelfBuff result: that included irrelevant combat
spells. Collapse alternative spells into one fixed slot; active icon/timer changes
without changing protected layout or click attributes in combat. Combined-family
slots are informational, with tooltip guidance to use the normal action bar to
switch. Single learned spells and racials retain secure user-click self-casts.
Unknown/restricted state is not evidence of absence. New Forever spells or unusual
localized names still need native coverage checks; do not claim exhaustive support.

## Appearance and controls

Native SmallActionButtonTemplate styling, checked active state, dark desaturated inactive state,
colored active state, native cooldown swipe, green buff time on the icon and small stack count. Missing
reminders show !; unreadable data shows ?. Details appear on hover. No repeated
ON/OFF/MISSING/CD captions, section lists or large dark backdrop. Small dividers
separate enabled groups; the row wraps at the configured width.

Cyan launcher left-click > Efficiency Alerts (or /gcefficiency): bar/group toggles,
icon size20–48px, width280–1000px and Move bar. Move closes settings, displays a blue
outline and Done button on the bar; drag its heading then Done. Right-click title
opens settings when locked, finishes moving when unlocked. Settings itself is
movable by its header. Bar position/preferences persist through the existing DB;
settings-window placement is session-only. Combat edits defer until combat ends.
No Blizzard Edit Mode data or other addon is modified.

The native reference remains
[StanceBar.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_ActionBar/Shared/StanceBar.lua)
and [StanceBar.xml](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_ActionBar/Mainline/StanceBar.xml).
Use their button appearance, never the actual StanceBar form handler. No copied
Hunter's Companion code or assets. Native duration objects pass only to native
cooldown widgets; secret scalar values are never inspected.

## Verification and limits

Model: Efficiency.lua. View/settings: EfficiencyUI.lua. Separate existing
GroupCompassEfficiencyDB; optional module removal remains supported. No dependency
or new runtime file. XP food needs explicit XP aura or readable food-tooltip
evidence; ordinary Well Fed alone stays unknown. English XP aliases and racial
fallbacks are incomplete localization, and item ownership/proximity is not inferred.

Regression covers class/race/learned filtering, rank deduplication, aspect/seal
collapse, Feign Death exclusion, active-family change during combat, missing/secret
auras, weapon slots, food/rest/bag state, camp removal, timers, group preferences,
movement close/Done behavior, shared window dragging, secure single-spell clicks,
combat deferral and optional-module startup. See TESTING.md and PROJECT_STATUS.md
for executed checks and native acceptance. No claim of native rendering validation
from the offline frame doubles. Hunter Cheetah alarm is implemented in ThreatAwareness.lua; its native gates remain open. See THREAT_AWARENESS.md.

## Hunter's Companion comparison — November23

Reviewed author's Hunter's Companion1.9.9 archive (CurseForge project1760011,
file9479864) in memory, without installing/executing/copying its code:
https://www.curseforge.com/wow/addons/hunters-companion/files/9479864

API.lua discovers current aspect by spell IDs/localized names. HUD.lua turns
Cheetah aspect text critical/red when UnitAffectingCombat(player) is true; this
is combat-state highlighting, not confirmation an enemy is targeting the hunter.
Its warnings cover pet happiness/health and low ammo/pet food. No PlaySound call
or distinct Cheetah sound/screen alert was found across the six source files.
It provides hunter/pet/ammo/food HUD features BlizzVision does not implement.
BlizzVision's different scope is cross-class upkeep/racials, temporary weapon
buffs, XP/rest reminders, navigation and nameplate threat/range markers.
Aspect detection and movable alerts partly overlap. Our requested Cheetah alarm
is TODO only; do not claim it works or is superior. No live performance or
reliability comparison was run. Keep the broader bar; reuse the separate hunter
addon for pet management instead of duplicating those features. Its All Rights
Reserved license means no source copying without permission.
