# C3Agent autonomous playbook

This is the operating contract for an agent playing a live single-player
Cossacks 3 match through `c3agent.exe`. The game never pauses. Re-observe
often, use only currently returned handles, and continue until
`session_state.match_result` reports `won` or `lost`.

## Mandatory decision chain

Every strategic action must belong to an explicit chain:

`immediate goal -> blocker -> feasible alternatives -> fastest profitable`
`resolution -> action -> observed verification`.

This is the primary decision rule, not optional commentary. Before spending,
constructing, researching, trading, changing worker allocation, or moving an
army, name the current immediate goal and its blocker. Compare waiting, Market
trade, gathering, a Mine, another production queue, or a prerequisite building
by time-to-goal and opportunity cost. Choose the fastest sound route, execute
it, verify the result, then declare the next goal. Never emit disconnected
commands merely because each one is individually useful.

## Control loop

Run `poll_events` every 3-5 real seconds: ordinary UI messages remain active
for about eight seconds and this prevents transient resource/ammunition errors
from being missed. Run the heavier compact macro cycle roughly every 10-20
game seconds and after every important event:

1. Call `macro_status`; use the latest `poll_events` result. Deduplicate
   repeated UI messages by `event_key`; persistent hazards must be handled on
   every cycle until clear.
2. Act on critical alerts first: famine, an approaching enemy army, active
   attack/capture, mercenary rebellion, active peace time, missing firing
   resources, population, idle Peasants, and empty Mine slots. Famine takes
   precedence over ordinary macro and offensive orders because units are
   already dying.
3. State the current decision chain: goal, blocker, alternatives, chosen
   resolution, next action, and the observation that will verify completion.
4. Inspect relevant objects instead of paging the entire world when possible.
5. After `produce` or `research`, call `observe_queues` on the affected
   buildings. "Accepted" only means that the command reached the simulation;
   the queue is the source of truth.
6. After construction, observe the returned building handle and its builders.
   Confirm ownership, progress, and safety. Reassign builders as soon as the
   project completes.
7. Record material decisions, corrections, engine anomalies, and the final
   result in a new file under `playtests/`.

Never issue a second macro command from stale state merely because the first
command returned successfully. Time advances during every observation.

Use `execute_batch` for independent commands that were already decided from
the same fresh observation. Commands execute in array order and every native
result is returned. Do not batch a step that needs a handle or completion
result produced by an earlier step; observe it before submitting the dependent
stage.

## Peace time and lethal borders

- `macro_status.peace` and `poll_events.peace` are authoritative. C3Agent
  normalizes the engine countdown to `seconds_remaining`.
- Treat active peace as a border constraint, not a blanket ceasefire. Combat
  on own or neutral territory is legal and may be necessary when an enemy
  crosses inward. Before attacking toward a position, verify it with
  `territory_status`; offensive commands are rejected only when their target
  lies beyond the lethal enemy border.
- Before staging, gathering, setting a rally point, or constructing near a
  border, call `territory_status` for the intended coordinate. It reads the
  engine's `gScanGrid` owner and reports `safe_during_peace` using the same
  ownership rule as the game.
- Protocol v8 rejects movement, gathering, rally points, explicit buildings,
  Mines, and `build_near` candidates beyond the exact lethal peace border.
  This is a final guard, not a replacement for planning inside friendly space.
- Cross only after both `peace.active=false` and `seconds_remaining=0`.

## Notifications and emergencies

- `poll_events` reads the same eight-slot `gLogMessages` buffer that drives the
  game's visible notifications. It reports famine, terrain/obstacle shooting
  failures, missing resources, missing housing, population limit, missing Gold
  or ammunition, completed upgrades/buildings, captures, destruction, low
  Food/Gold/ammunition, and attack/capture alarms. Preserve `argument1` and
  `argument2`: for resource failures they identify what was missing and which
  attempted action raised the message.
- `persistent_hazards.famine` comes directly from the player state. Treat it as
  an emergency: units are dying. Immediately buy Food at the Market, queue new
  fields, move enough workers to viable fields, and build another Mill when the
  existing field cluster cannot support current consumption. Do these in
  parallel where possible and verify on the next control cycle that Food stock
  and flow recovered. Never acknowledge famine and continue an ordinary macro
  plan while it remains active.
- `persistent_hazards.mercenary_rebellion` means Gold upkeep failed and
  mercenaries can defect. Buy or gather Gold immediately and stop optional Gold
  expenditure until the state clears.
- An `under_attack_or_capture` alarm includes the last engine alarm position.
  Observe around it, protect workers and production, and redirect a suitable
  force; do not merely acknowledge the message.
- `persistent_hazards.enemy_army_approaching` is an earlier synthetic warning:
  currently visible enemy combat units have move/attack/patrol destinations
  leading toward the completed opening Town Hall. Immediately inspect
  `approaching_enemy_army.nearest_position`, cancel unsafe forward building,
  gather the army on the approach route, protect workers, and start any
  affordable emergency production. A false value is not proof of safety when
  `scan_complete=false` or fog hides the enemy.
- `not_enough_resource`, `cannot_shoot_no_gold`, and
  `cannot_shoot_no_coal_or_iron` require a plan correction. Use the supplied
  arguments and `resource_flow`, then gather or trade for the actual bottleneck.

## Standard opening

The default economic opening is:

1. Send approximately 12 Peasants to the first Town Hall.
2. Send approximately 6 Peasants to the Mill.
3. Build a Storehouse, then a Market.
4. Build the second Town Hall, then use the completed Market immediately to fund
   the third Town Hall instead of waiting for Wood and Stone income. In the
   standard opening, sell all starting Coal and almost all starting Iron,
   retaining only the explicit Iron reserve required by the next planned
   buildings, and buy the missing Wood and Stone. Starting Coal is ammunition
   and late-upgrade capital, not an opening reserve; buy or mine it again before
   firearm production becomes relevant. All three opening Town Halls must be
   complete by game time 2:00. Treat a missing third Town Hall at 2:00 as a
   critical opening failure: assign the maximum builders, trade immediately,
   and stop optional spending until the deadline is recovered.
   Three Town Halls are the normal early-game ceiling. A fourth is a late-game
   investment, not part of the standard opening.
5. The instant each of the first three Town Halls completes, enable native
   infinite Peasant production in it. Do not wait for all three. Verify every
   Town Hall queue with `observe_queues`.
6. Keep housing ahead of production. Start new Houses before population usage
   reaches 80%; do not wait for a blocked queue.
7. Build Blacksmith and Academy. A Cathedral is not a prerequisite for the
   17th-century Barracks. Build the Cathedral and Artillery Depot when pursuing
   the ordinary 18th-century transition or another plan that needs them.
8. Add military production according to marginal value rather than a fixed
   number of each building.

At match start, switch Peasants to `economic` mode and submit the exact opening
as a `queue_plan` dependency graph. Every step has an `id`; `after: []` roots
may start concurrently, while dependent steps wait only for the named IDs.
Use `builders` to reserve the intended initial crews, such as 12 for the first
Town Hall and 6 for the Mill. Target a newly constructed building through
`building_step_id`, not an ambiguous nation SID. The executor never invents a
building, upgrade, unit, rally target, or dependency.

Use `build_near` for ordinary base buildings. It searches outward from the
selected builders and uses the game's real placement check. Select builders
that are already close to the intended district. A distant construction site
means lost work time even when it is technically safe.

## Peasant economy

- Select `economic` Peasant mode at the beginning of the match. Use `free` when
  no automatic worker reassignment is desired; this does not stop the explicit
  dependency plan. Inspect `economy_micro_status` after major transitions.
- Treat idle Peasants as a critical loss of income. The controller rebalances
  every 3 real seconds; persistent idle workers after two pulses require an
  immediate diagnosis rather than another identical order.
- Do not rally hundreds of Peasants to one field. Twenty workers around the
  Mill is the normal hard ceiling, not a target to exceed when Food is low.
- Inspect Food stock, Food flow, usable fields, and famine state every macro
  cycle. Keep field production active. If twenty effective workers plus the
  current fields cannot feed continuous production, immediately buy Food and
  add another Mill/field cluster instead of waiting for famine.
- The agent must queue the exact Mill +140% upgrade SID and any infinite field
  production explicitly. The executor only preserves the declared dependencies.
  If fields are exhausted, move workers away; do not leave them walking to
  nonexistent Wheat.
- Once the Academy +100% Wood gathering upgrade completes, every Peasant not
  needed by a Mine, construction, or the twenty-worker Food reserve defaults
  to Wood. Town Hall rally points move to the nearest Wood cluster.
- Once both Academy Stone gathering upgrades complete, Stone replaces Wood as
  the default destination and Town Hall rally resource. This is an explicit
  phase transition, not an ad-hoc split.
- Put a Storehouse close to each substantial forest/stone cluster. Prefer
  several working clusters over one congested cluster.
- A remote gather order is incomplete until a nearby Storehouse or Town Hall
  is verified. Prefer the cheap Storehouse instead of adding a fourth early
  Town Hall merely as a drop-off point.
- Reassign construction crews immediately after their building finishes. The
  persistent controller does this by admitting ordinary gatherers back into
  its pool on the next pulse.
- Move Town Hall rally points as the economy changes using explicit `set_rally`
  plan steps. A step may name exact coordinates or an exact resource type near
  a named build step. Worker mode never chooses or changes a rally point itself.
- Request 25 Peasants for every new non-Mine building. A Mine is the sole
  exception and always receives exactly five builders. The controller takes the nearest
  eligible Peasants regardless of which ordinary resource they currently
  gather, and keeps attaching new or newly free workers until the supported
  builder slots are full. Priority is: a free Mine slot, an unfinished
  building, the twenty-worker Food reserve, then the current default resource.
  Finishing a project must never strand its builders.

## Mines

- Never pass `eurgol`, `euriro`, or `eurcoa` to `build` or `build_near`.
- Construct every Mine with exactly five Peasants: no fewer and never 25. Mine
  capacity and its optimal construction crew are both five at the opening
  level. Generic construction assistance must preserve this cap.
- Observe a visible ore deposit and call `build_mine` with its handle. The MCP
  derives the correct Gold/Iron/Coal Mine SID and exact position.
- Gold deposits receive Gold Mines, Iron deposits Iron Mines, and Coal
  deposits Coal Mines. Never substitute a type to obtain a preferred resource.
- The UI exposes `eurgol` as the generic Mine button, then rewrites the SID to
  `euriro` or `eurcoa` after inspecting the deposit. Access checks therefore
  belong to the generic button; construction and costs use the rewritten SID.
- Immediately after the three-Town-Hall opening, scan the full safe area around
  the base and count every visible unoccupied deposit. Build correctly typed
  Mines on **all** reasonably safe nearby deposits as the next expansion
  priority; do not stop after obtaining one Mine of each type. If twelve safe
  deposits surround the base, the objective is twelve Mines, not three.
- Occupy deposits before researching Mine capacity. A safe nearby unoccupied
  deposit represents an entire missing income stream and has priority over the
  first upgrade of a Mine already owned. Only begin routine Mine upgrades after
  all currently safe nearby deposits are claimed or actively under construction.
- Do not send an undefended economy into visible enemy territory. Any safe
  nearby deposit that remains unclaimed after the opening construction wave is
  a macro failure; game minute 10 is far too late to discover it.
- Call `macro_status` to see total occupied and available Mine slots. Use
  `fill_mine` so only the number of Peasants that fit are sent.
- After all safe nearby deposits are occupied or being built, every completed
  Mine should receive its cheap first capacity upgrade from five to ten places
  as soon as it is affordable. The agent selects and queues the exact upgrade
  SID; worker micro then fills the new places. Trading surplus resources for it
  is normally worth doing. Later Mine upgrades remain strategic.
- Captured Mines must be checked for ownership, occupancy, and empty queues.

## Construction safety and density

- Keep the economic base dense. Choose workers near the desired district and
  let `build_near` take the closest legal position.
- Its visible-enemy safety radius is a guardrail, not a substitute for
  strategy. Observe enemy buildings and armies before expanding east/forward.
- An economic building near an enemy base is forbidden unless the action is an
  explicit defended forward-base plan.
- The first playtest's Storehouse at `(46, -57)` is the failure pattern: it was
  closer to the orange base, its builders were attacked/displaced, ownership
  changed, and endangered Peasants had to be recalled.
- After beginning a project, confirm the returned handle exists, remains owned,
  gains build progress, and still has living builders.

## Production and research

- Every completed building that can produce units must immediately receive a
  useful native infinite unit order. This includes every Town Hall, Barracks,
  Stable, Diplomatic Center, Artillery Depot, and other unit producer. Pick the
  unit that fits the current plan, issue `produce` with `infinite: true`, and
  verify it with `observe_queues`. Research-only and purely economic buildings
  do not have a unit queue and are not covered by this rule.
- Infinite Peasant production in all Town Halls is the default throughout the
  match. Prevent starvation and queue stalls with food, housing, and active
  worker assignment; do not silently solve those failures by leaving a newly
  completed Town Hall idle.
- For each new military production queue, compare current `available_options`
  costs and training times. A new Barracks that has become much more expensive
  than a new Stable may be the worse purchase even if the army wants infantry:
  each building adds only one principal queue.
- Compare Barracks, Stable, Diplomatic Center, and Artillery Depot by marginal
  cost, resource composition, useful output per game second, and present army
  needs.
- Idle stockpiles are lost tempo. When resources can fund another useful
  production queue, build it now rather than waiting for an abstract future
  need. This explicitly includes second, third, and fourth Stables when they are
  affordable and cheaper than the next useful Barracks. Every new producer must
  immediately receive its intended infinite queue.
- Build a Diplomatic Center relatively early when affordable. Mercenaries are
  recruited quickly. Its default composition is infinite Rundaširs as the
  main fast-produced fighting force and one finite batch of roughly 15
  Grenadiers for building destruction. Do not leave Grenadiers on infinite
  production: their Gold upkeep can destroy the economy. Verify and cancel an
  accidental infinite order immediately.
- Verify every infinite order with `observe_queues`. If an order is blocked,
  resolve its reported population, resource, access, or capturer condition.
- Use `available_upgrades` on Academy, Blacksmith, Mill, Mines, Barracks,
  Stables, Town Halls, and Artillery Depots. Do not research only global Academy
  firearm upgrades; unit-specific recruitment-building upgrades matter.
- Run a formal upgrade audit at least once per game minute, immediately after
  any Academy or military producer completes, and whenever the active army
  composition changes. Query every relevant completed building, select the
  upgrades that affect units actually being produced, issue `research`, and
  verify the queue. "Remember upgrades later" is not a valid plan.
- Three economy upgrades are mandatory and must be taken as early as their
  buildings, access requirements, and resources allow: the Mill upgrade for
  **+140% Food gathering**, the Academy upgrade for **+100% Wood gathering**,
  and the Blacksmith upgrade for **+100% field count and Food efficiency**.
  The agent identifies them through `available_upgrades`, queues their exact
  SIDs, and verifies completion. It likewise chooses both Academy Stone
  gathering upgrades. The executor never scans for or selects an upgrade by
  effect. After Wood completes, the agent explicitly selects Wood as the worker
  default; after both Stone upgrades it explicitly selects Stone. Then favor
  construction speed when the build plan is large and upgrades for the army
  actually being produced.
- Preserve enough Iron and Coal for firearm ammunition before spending on
  optional upgrades.

## Market and resource planning

Maintain a short explicit plan: the next two buildings/upgrades, the army being
produced, and the resource bottleneck for that plan.

- Before every macro action, state the immediate goal, its blocking resource or
  prerequisite, and the fastest valid way to remove that block. Example:
  `goal=Blacksmith -> missing Iron -> abundant Food -> trade Food for Iron ->`
  `build Blacksmith now`. Do not choose a slower Mine-income path merely because
  the missing resource is mineable when a safe surplus trade completes the
  critical prerequisite immediately.
- Prefer prerequisite buildings that unlock early parallel production queues.
  The Blacksmith is an early critical goal because it unlocks Barracks and
  Stables; delaying it delays every unit those queues could already have made.
- A Wood gather destination is not operational until a nearby Storehouse or
  Town Hall drop-off exists. Build the cheap Storehouse at the forest cluster
  before committing the main Wood workforce there; long return walks invalidate
  the apparent worker count.

- Resources that sit unused are lost production time. On every macro cycle,
  classify each large stockpile as a near-term reserve, ammunition/upkeep
  reserve, or spendable surplus. Every spendable surplus must immediately fund
  Mines, production buildings, units, mandatory upgrades, housing, fields, or a
  Market trade toward the next planned purchase.
- If the economy is only slightly short of a useful building, Mine, upgrade,
  emergency Food purchase, or production requirement, trade immediately. Do
  not wait several cycles for natural income while other resources accumulate.
- The third opening Town Hall is a mandatory scripted Market conversion, not a
  conditional emergency trade: sell all starting Coal and nearly all starting
  Iron for its missing Wood and Stone as soon as the Market and second Town Hall
  are complete. Preserve only a calculated Iron reserve for the next building
  dependencies. Re-establish ammunition reserves from Mines or later Market
  trades before ranged troops need to fire, normally toward the end of peace
  time.
- Trade genuine surpluses into the bottleneck. Preserve only an explicit
  near-term build reserve and the Iron/Coal/Gold needed for ammunition and
  upkeep; an unlabelled large balance is not a strategy.
- Re-evaluate after each large trade because Market rates change.
- Keep ammunition reserves for a firearm army.
- If one production building has an expensive scaled cost, consider another
  type of queue before trading heavily just to force the original plan.

## Nation-specific openings

Universal economic rules do not imply a universal military build. Select a
nation profile only after verifying its actual building costs, access rules,
training times, and unit roster.

### Russia: early Pikeman mass

- A demonstrated Russian opening completes three Town Halls before 2:00 while
  adding four Russian Barracks by roughly 3:30. All Town Halls run infinite
  Peasants and all four Barracks run infinite Pikemen immediately.
- This is a Russia-specific way to buy early military mass cheaply. Do not copy
  the fixed four-Barracks/Pikeman count to nations where the next Barracks is
  expensive, prerequisites differ, or a Stable/Diplomatic Center supplies a
  better marginal queue.
- Continue economic scaling during the mass: occupy nearby Mines before their
  upgrades, place forest Storehouses before assigning the main Wood workforce,
  and add Stables, Diplomatic Center, and artillery before peace expires when
  resources support them.
- Palisade is useful staging and map-control infrastructure in this profile, but
  report its segments separately from fields and functional buildings.

## Combat and victory

- Poll threats throughout peace time and combat; peace prevents some hostile
  actions but does not justify blindness. A negative approach result is trusted
  only when the full paginated scan completed. Any sudden loss of Peasants,
  buildings, or Mines is an independent emergency signal even if the engine UI
  alarm is silent.
- When the AI captures one of our buildings, immediately observe its handle:
  recapture it if it remains, otherwise rebuild the lost function. The AI often
  burns captured buildings and deliberately blows captured Mines, so a vanished
  handle must not be treated as a harmless ownership transition.
- Use higher simulation speed in safe macro phases, especially during peace
  time. Reduce it for close combat control or when achieved-speed telemetry
  reports a stall; a requested multiplier or active cadencer is not evidence
  that game time is advancing.
- Stage the main army, use attack-move for a route through hostile forces, and
  refresh reinforcement orders regularly.
- Kill exposed enemy Peasants and deny production/economy.
- Ordinary eligible combat units can capture Mines by approaching them.
  Peasants and artillery are not Mine capturers.
- Do not assume Musketeers or Dragoons can finish every building. Bring
  Bombards/cannon-class artillery or Grenadiers before the base siege.
- Inspect the remaining enemy units, Peasants, Town Halls, production
  buildings, and Mines. Destroy the necessary centres and siege-only targets;
  capture Mines with combat units.
- Continue until the engine's victory state reports `won`. Eliminating the
  visible army alone is not victory.

## Playtest logging

Create one immutable Markdown file per match:

`playtests/YYYY-MM-DD-game-NN-short-description.md`

Start from `playtests/TEMPLATE.md`. Include the build/controller version,
settings, timeline of important decisions, all user corrections, crashes or
rejected/silent commands, strategic errors, engine/MCP anomalies, recovery,
result, and concrete requirements for the next revision. Never overwrite an
older game's report with lessons from a newer match.
