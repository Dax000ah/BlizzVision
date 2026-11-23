# Efficiency Alerts — November 23, 2026

Tony confirmed: buffs/upkeep only, not a second combat rotation bar. Reference:
Forever's built-in paladin aura/stance bar. No provider addon modifications.

## Native reference and behavior

[Blizzard StanceBar.lua](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_ActionBar/Shared/StanceBar.lua)
sets the active button checked, uses white RGB when castable and .4 RGB otherwise,
and calls CooldownFrame_Set for the spell cooldown. Its
[StanceBar.xml](https://github.com/Gethe/wow-ui-source/blob/forever/Interface/AddOns/Blizzard_ActionBar/Mainline/StanceBar.xml)
inherits SmallActionButtonTemplate. Reuse that visual template on Forever;
never repurpose the actual StanceBar or call its form-selection handler for spells.
Use secure user-click spell actions prepared outside combat. No automatic casting.

Active buff duration and cast cooldown are independent: checked button + green
BUFF timer below, native dark cooldown sweep + CD label above. Both may coexist.
Missing/readable aura is different from restricted/unavailable aura data: unknown
must not produce a false missing-buff warning. Never inspect secret cooldowns.
Pass native duration objects directly to native cooldown widgets when available.
Do not sort/move protected spell buttons in combat; defer settings/rebuilds.

Groups: Racials, Class upkeep, Weapon enhancements, XP & rest, Camp benefits.
Each is independently optional. Discover only learned spells; deduplicate ranks
from the spellbook. Race determines racial candidates, including class-specific
Eureka variants. Use localized Racial subtext when available to discover additions.
Passive racials are not actionable cooldowns. Full class scope is maintenance
buff families across all nine classes; direct attacks/heals are excluded.

## Research inventory and limits

| Group | Candidates / authoritative state |
| --- | --- |
| Racials | All learned active racial spells; Human Will to Survive/Perception; Dwarf Stoneform/Find Treasure; Night Elf Elune's Light/Shadowmeld; Gnome Eureka/Escape Artist; Orc Blood Fury/Shatter Curse; Undead Will of the Forsaken/Cannibalize; Tauren War Stomp/Cultivation/Plainsrunning; Troll Berserking/Rapid Regeneration; Skyborne Read Leyline/Skysight/Walk on Air. Spellbook/client cooldowns determine actual availability; no fixed cooldown guesses. |
| Hunter | Aspects and personal upkeep; only one aspect is expected at once. |
| Mage | Intellect/Brilliance, armor families, Mana Shield/Ice Barrier. |
| Paladin | Auras, seals, blessings and their greater variants; alternatives are not simultaneous requirements. |
| Priest | Fortitude, Spirit, Shadow Protection, Inner Fire/Will, shields and maintenance forms. |
| Druid | Mark/Gift, Thorns, Omen of Clarity and forms. |
| Shaman | Shields, weapon imbues; weapon status is also tracked by the enchant API. |
| Warlock | Armor, Detect Invisibility, Unending Breath, Soulstone and pet support where self-aura exists. |
| Warrior | Shouts; temporary buff duration is not cast cooldown. |
| Rogue | Slice and Dice, poisons through temporary weapon enchants. |
| Weapon enhancements | Sharpening stones, weightstones, wizard/mana oils, rogue poisons, shaman imbues and other temporary enchants use GetWeaponEnchantInfo. Track main/off hand separately, exclude shields/empty slots. Permanent enchants are not temporary reminders. An enchant missing does not prove a compatible consumable is owned. |
| XP food/drink | Track the actual Well Fed XP Boost, not every food animation or generic stat buff. Forever Nutritious food/drinks can supply the effect. |
| Sleeping bag | Cozy Sleeping Bag and its stacking Well-Rested buff; show stacks and actual aura time, not a manufactured timer. A party member's bag may supply it too. |
| Rested XP | GetXPExhaustion is a resource pool, not a duration. Show remaining XP, never a false countdown. Camp Tent replenishes it conditionally. |
| Camp | Basic/upgraded campfires support profession objects. Tent/Boosted Rest belongs to rest; the other benefits substitute class buffs. Nearby objects/other players' inventory cannot be exhaustively detected through public APIs. Missing-buff reminders must not claim a camp is available nearby. |
| Other bonuses | Legacy Well Rested changes rested gains/cap; Gourmand changes food duration. Treat those as modifiers, not missing timed consumables. Seasonal/event bonuses need verified Forever availability before catalog additions. Do not import Retail/SoD XP consumables uncritically. |

[Official development notes](https://us.forums.blizzard.com/en/wow/t/wow-forever-beta-development-notes-%E2%80%93-updated-november-2/2360696/1)
confirm revised racials, including Eureka's change to an eight-second effect;
runtime must read the client rather than preserve stale beta charge counts.
[Official camping overview](https://news.blizzard.com/en-us/article/24301516/gather-around-the-campfire-in-world-of-warcraft-forever)
lists First Aid Kit/Fortitude, Fishing Bowl/Kings, Mana Well/Wisdom,
Sharpening Wheel/Strength of Earth, Enchanted Lute/Mark of the Wild,
Incense Candle/Intellect, Camp Chair/Moonkin Aura, Faction Banner/Spirit,
Camp Tent/rested XP and Reagent Bot/vendor utility. These class-equivalent
bonuses are mutually exclusive; missing camp-specific aura alone is not a gap.
[Official hotfixes](https://worldofwarcraft.blizzard.com/en-us/news/24315281/wow-forever-hotfixes-november-13-2026)
added the sleeping-bag Resting aura November 17. Resting itself is not the
earned stacking XP buff. [Official Legacy overview](https://news.blizzard.com/en-us/article/24303313/world-of-warcraft-forever-deep-dive-panel-recap)
describes rested-cap/gain modifiers. No guessed total XP percentage is shown.

## Configuration and acceptance

A peer Efficiency Alerts page in GC's shared settings shell: enable bar and
individual groups, icon size, bar width, rows derived from width, and an explicit
Move bar mode with a blue Edit-Mode-style selection outline. Position persists;
dragging/layout/secure attributes cannot change during combat. Do not inject a
system into Blizzard Edit Mode or overwrite its saved layouts.

Offline gates: race/class/learned filters, rank deduplication, active vs missing vs
unknown, independent cooldown/buff timers, weapon slots, XP/camp equivalents,
group preferences/persistence, protected combat deferral, settings shell and
package/startup with optional modules absent. Native gates: compare actual
paladin art, secure click switching, learned/racial detection, restricted combat
data, timers and drag/layout at different UI scales. Completeness means documented
families plus client-discovered racials, not knowledge of every unavailable item
or seasonal buff. Record any native catalog gap rather than claiming otherwise.

## Implemented scope and remaining acceptance

0.13.0 isolates the model/catalog in Efficiency.lua and the secure bar/settings
in EfficiencyUI.lua, with a separate GroupCompassEfficiencyDB. Two TOC entries,
one guarded Core initialization call and one optional Options page are the only
integration points. Removing the two module entries leaves GC functional.
Startup replay verifies this; nothing is injected into another addon.

Native C_Spell.IsSelfBuff supplements class-family seeds for learned new self-
buffs. Group buffs have explicit family seeds because helpful heals are not upkeep
buffs. Ranks are deduplicated by localized name in spellbook order. Native Racial
subtext discovers additions; race/name fallbacks cover client omissions. English
names for new racials and XP/camp aliases are not a complete localization system.

XP reminders cover food/drink XP effects, earned sleeping-bag stacks, rested pool
and tent eligibility/reuse. Legacy is a passive modifier explained in tooltips;
no talent-choice automation or claim that a campfire itself grants percentage XP.
No guessed holiday/event bonuses are advertised as available in Forever.
A positive readable food tooltip or explicit XP aura is required; ordinary Well
Fed without readable evidence is unknown. Combined Camping matches readable
feature names; unresolved components stay unknown, while class equivalents work.
This is a researched base inventory, not native verification of every spell,
food, client aura label or future event bonus. Capture gaps with the diagnostic.

Weapon enhancement tracking uses temporary main/off-hand enchant state, so it
covers stones, oils, poisons, shaman imbues and other API-reported temporary
coatings without maintaining item-rank lists. Shields/frills and permanent
weapon enchants/scopes are excluded. Inventory availability, campsite proximity,
reagent availability and placement legality are not inferred from a missing buff.
These reminder buttons are informational; only learned spell buttons cast.

Controls: independent group toggles, icon20-48, width280-1000, automatic wrapping,
blue selection Move mode and saved center-relative position. This is GC's editing
control, not a new system registered in Blizzard Edit Mode. No protected frame
layout, visibility or action attributes change during combat; edits queue.

Use native small action-button art, not the actual StanceButton handler, because
that handler casts a shapeshift form by index. Secure spell attributes target the
player and require user input. Native duration objects stay opaque and go only
to Cooldown widgets. Restricted scalar fallback shows CD ? instead of inspecting
or guessing it. Active buff duration is green B; cooldown is native dark swipe/
CD; tent's reuse restriction is amber CD; stack counts are separate.

Tests and native steps are maintained at the top of TESTING.md. All new behavior
still needs Forever's real rendering, spell-click and data/placement acceptance.

Final offline/package gates:22 Lua5.1 suites, two optional-module removal startup
replays,45 source/test loadfile checks, structure/no-orphan validation, diff
whitespace and UTF-8/credential scan all PASS. Verified existing33 installed
0.12.0 files before changes; all35 Forever GC files now match0.13.0 ZIP/source.
Only GC TOC/Core/Options and the two new modules were written. No provider,
SavedVariables, backup, Git commit/push or Drive mirror write. Restart Forever
before native acceptance. Per-class/per-race and every item/aura variant remain
client checks, not established by the fixture coverage.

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
buffs, XP/rest/camp reminders, navigation and nameplate threat/range markers.
Aspect detection and movable alerts partly overlap. Our requested Cheetah alarm
is TODO only; do not claim it works or is superior. No live performance or
reliability comparison was run. Keep the broader bar; reuse the separate hunter
addon for pet management instead of duplicating those features. Its All Rights
Reserved license means no source copying without permission.
