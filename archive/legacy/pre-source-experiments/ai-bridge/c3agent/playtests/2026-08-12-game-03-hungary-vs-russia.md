# C3Agent playtest 03 - Hungary versus Russia

- Date: 2026-08-12
- Result: victory
- Human player slot: blue, controlled by C3Agent
- Agent nation: Hungary
- Enemy players: orange Russia
- Map/settings/fog: single-player random map, fog disabled, 15-minute peace
- `c3agent.exe` commit/hash: `8df9b47` plus live working-tree observations
- Controller protocol: v5

This file belongs only to this match. Do not add later-match events here.

## Technical prelude

The human launched the game and entered the map; C3Agent attached to
`cossacks.exe` PID 1688. Earlier Mine SID fixes were already present. The match
was played without pausing the simulation.

## Timeline and decisions

- Executed the three-Town-Hall opening and enabled infinite Peasant production.
- Built the compact economy, Market, Blacksmith, Academy, military production,
  Diplomatic Center, Mines, housing, and resource Storehouses.
- Completed all three mandatory economy upgrades: Mill +140% Food gathering,
  Academy +100% Wood gathering, and Blacksmith +100% fields/Food efficiency.
- Built new Coal and Iron Mines with 25 requested builders. The engine accepted
  its maximum five builders and all five remained inside each completed Mine.
- Staged at the verified safe peace border near `(20, -85)`. The enemy side
  near `x=0` remained lethal until peace expired at game time 900.
- Attacked after peace ended. A single congested army order was replaced by
  splitting the force across three Barracks targets, which produced a much
  better assault frontage.
- Destroyed both Russian Town Halls, production, the field army, and captured
  an enemy upgraded Gold Mine. Victory registered at game time 1180.31 (19:40).

## User corrections

- Peace time must be explicitly accounted for, but combat must not be globally
  disabled: defensive or neutral-territory fighting may be valid during peace.
- Mines must match their deposits exactly: Gold on Gold, Iron on Iron, Coal on
  Coal. Safe nearby Mines are a first economic priority.
- Resource clusters need nearby Storehouses; a fourth Town Hall is normally a
  late-game investment rather than an early drop-off point.
- Always request 25 Peasants for construction. Attach newly produced Peasants
  when an early project has too few builders.
- Idle Peasant priority is free Mine slots, helping unfinished construction,
  then gathering the resource bottleneck. Idle Peasants at any time are bad.
- About twenty workers are sufficient at one Mill/field cluster; plant fields
  and send excess workers primarily to Wood after its Academy upgrade.
- Diplomatic Center composition should be infinite Rundaširs and only about
  15 Grenadiers. Grenadiers are the limited siege component, not the main army.

## Agent mistakes

- `fill_mine` reported acceptance but did not put Peasants inside Mines. All
  three initial Mines remained at two of five workers. The controller called a
  generic resource-gather order at the Mine coordinate rather than the native
  go-inside order. Newly constructed Mines happened to retain all five builders,
  partially recovering the economy. Required fix: call
  `_player_OrderUnitsToGoInside` and verify occupancy.
- Idle Peasants repeatedly grew into the hundreds while three Town Halls kept
  producing. At one point 174 were idle and no Peasants were gathering Food.
  Required fix: controller-side `optimize_peasants` with Mine, construction,
  Food, Wood, and Stone priorities.
- One House received only 13 builders because only the current idle list was
  selected. Construction selection must top up to 25 from lower-priority
  gatherers rather than accepting a slow build.
- The Mill's fields exhausted and Food workers fell to zero before field
  production was enabled. The Mill accepted infinite `field` production only
  late in the match. The controller must monitor food jobs and maintain fields.
- Both Grenadiers and Rundaširs were placed on infinite Diplomatic Center
  queues. Mercenary upkeep exceeded 10,000 Gold per interval and progressively
  ruined Market exchange rates. MCP lacked production cancellation. Required
  fix: finite 15 Grenadiers, infinite Rundaširs, plus `cancel_production`.
- Sending the entire army exceeded the protocol's 256-handle limit. Manual
  chunking was needed. Required fix: server-side transparent handle chunking.
- The first concentrated building attack congested the army. Splitting the
  force across several nearby production targets fixed pathing and frontage.

## Engine and MCP behavior

- `build_mine` selected correct native Mine types after the SID fixes.
- A Mine built by five Peasants kept all five inside on completion, proving the
  engine can fill a Mine through construction even though `fill_mine` was wrong.
- Native engine scripts expose `_player_OrderUnitsToGoInside` for Mine entry,
  `_player_OrderUnitsToBuild` for joining existing construction, and
  `_unit_CancelUnitProduction` for removing finite or infinite queue entries.
- The 256-handle protocol cap was observable during the main army command.
- No crash or access violation occurred in this match.

## Economy and production

Three Town Halls continuously produced Peasants. Late-game Mine state was seven
Mines with 31 of 40 slots occupied, including the captured enemy Gold Mine.
Mandatory economy research completed. Production queues covered Barracks,
Stable, and Diplomatic Center, but excessive uncancelable Grenadiers caused a
major Gold/upkeep failure. Housing and worker allocation needed too much manual
intervention. Market trading compensated temporarily, at worsening rates.

## Combat

The army waited at the exact safe border until peace ended, then invaded.
Multi-target pressure worked better than one enormous target order. The force
destroyed both Town Halls and the principal Russian base, killed the army and
Peasants, and captured a Mine. Grenadiers supplied building damage, but far more
were recruited than strategically or economically justified.

## Result and evidence

`session_state.match_result` reported `won` at game time `1180.31`. Final state
was approximately 765 owned units, 265 Peasants, 30 buildings, and 17 remaining
orange objects when the engine declared victory.

## Requirements for the next revision

1. Replace `fill_mine` with the real native go-inside order.
2. Add `assist_construction` and `cancel_production` MCP commands.
3. Add controller-side `optimize_peasants`, prioritizing Mine vacancies and
   maximum construction crews before resource gathering.
4. Make group orders transparently chunk more than 256 handles.
5. Encode the Diplomatic Center composition and finite Grenadier rule.
6. Verify Mine occupancy, construction builder counts, queue cancellation,
   fields, and idle-worker recovery during the next live match.
