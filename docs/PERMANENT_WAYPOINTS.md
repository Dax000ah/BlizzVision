# Permanent waypoints — 0.14.5

User-created points can be kept after arrival: check **Keep after arrival (remove
manually)** in Waypoints & help before Add Waypoint or Save my location. These
are ordinary editable/removable TomTom points, saved through reload with per-point
cleardistance0. Unchecked uses TomTom's normal arrival distance; all points created
here remain saved through reload until removed. This is distinct from the built-in
catalog below. Deneb Walker belongs to this user-created type, not the locked catalog.
Paste `Arathi Highlands 27.1 58.8 Deneb Walker - First Aid Books` with Keep checked,
or `/blizzvision waypoint keep Arathi Highlands 27.1 58.8 Deneb Walker - First Aid Books`.
Repeating the exact name/location converts an existing saved BlizzVision point in
place without removing it or retargeting the active journey. Other-addon collisions
are rejected. No one-off character import or recreation after manual removal.

Left-click the cyan BlizzVision icon > **Waypoints & help**, or use **Manage
waypoints** in the right-click quick menu. Scroll below the saved TomTom points
to the always-listed Permanent waypoints. Check individual
locations, **Select all**, or **None**. Selections start empty and persist per
character in the existing `GroupCompassWaypointsDB.permanent` table.

Each permanent row has a checkbox in place of Edit, plus Navigate. The checkbox
only controls quick-menu visibility; Navigate works for unchecked points too.
Permanent locations have no Edit or Remove operation. Select all/None and city/
trainer grouping remain; the separate sidebar category is consolidated here.

Right-click the icon: checked locations appear directly under **Permanent
waypoints**, with SW/IF prefixes and location tooltips. Click one to request its
golden path through stock Shortest Path. Unchecking hides the shortcut; it does
not cancel an active route. No TomTom point is created or required. Existing
waypoints, icons, ownership, retry and stop behavior remain unchanged.

## Catalog and provenance

107 entries: two city arrivals plus 105 trainer references (51 Stormwind,
54 Ironforge). The full catalog is in `GroupCompass/PermanentWaypoints.lua`.
Groups cover class, profession and other/weapon trainers, including pet, portal,
demon and specialization trainers. City arrival landmarks use the flight masters:
Stormwind Dungar Longdrink at 71.29,72.23; Ironforge Gryth Thurden at 55.50,47.74.

Facts were read from the installed QuestieDB Forever 1.1.4 baked metadata,
flavor Forever, contract 4. Source `QuestieDB_Forever.toc` SHA256:
`a405feea3984e038e4a92b5c29e0be0bd73ef83401b2062f4b310d23f8910ebc`.
An independent CBOR reader extracted names, titles, flags and spawn coordinates.
No Questie source/runtime logic is copied or required by this feature. Trainer
flags plus named Trainer services include vendor-based demon trainers and
Judith Carol. NPC facts are built in; no runtime Questie dependency is added.

Web cross-checks, November 23, 2026:

- [Forever trainer directory](https://outof.games/realms/forever/npcs/trainers/)
- [Stormwind Forever map](https://urgametips.com/wow-forever/zones/stormwind-city/)
- [Ironforge Forever map](https://urgametips.com/wow-forever/zones/ironforge/)
- [Dungar Longdrink](https://bindonforever.com/npc/352)
- [Gryth Thurden](https://outof.games/realms/forever/npc/1573-gryth-thurden/)

Stormwind uses Forever coordinates, which differ from Classic Era (for example,
Therum Deepforge: 63.66,37.01 rather than 56.8,16.2). Do not substitute Era or
Hardcore coordinates. This catalog is Forever-specific even though BlizzVision
can also load on Classic clients. It is a reference snapshot, not live NPC tracking
or proof that every NPC is currently available. Names are English. Trainer level,
skill and quest requirements, moved NPCs, building entrances and indoor floors
need native verification. Durtham Greldon has no specific trainer title and is
not assigned a guessed class/profession. Profession-only recipe vendors are
outside this trainer catalog.

## Implementation and checks

`PermanentWaypoints.lua` owns the catalog, selections and hosted checkbox page.
Options adds a persistent sidebar category; RouteMenu shows selected entries in
their own section and refreshes on checkbox changes. Routing validates the selected
stable key and reuses the existing public Navigate path. Checking entries neither
populates TomTom nor floods the compass/map; the accepted route uses our existing
route marker. No separate routing engine, private provider API or dependency.

Offline regression covers 107 unique valid locations, Forever additions and city
anchors, actual all/none/individual controls, saved reload, existing-point
preservation, shared options composition, live menu filtering and bounded scrolling,
stock API routing, missing provider/combat guards and snapshot retry without TomTom.
23 Lua suites plus two optional-module startups and 47 Lua syntax checks are the
verification targets; consult the latest PROJECT_STATUS.md for executed results.

Native acceptance remains open: restart Forever, inspect the new page, check two
locations, use their right-click routes and verify all/none, scrolling and reload
persistence. Existing TomTom points must remain unchanged. Sample actual city,
class/profession/weapon, pet/portal/demon and new Forever trainer locations and
building/floor access. Offline frame/API doubles cannot establish these outcomes.
