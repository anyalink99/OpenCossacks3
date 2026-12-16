# C3Agent playtest 04 - Netherlands versus Bavaria

- Date: 2026-08-12
- Result: victory
- Human player slot: blue, controlled by C3Agent
- Agent nation: Netherlands
- Enemy players: orange Bavaria
- Map/settings/fog: single-player random map; exact lobby settings were not captured in the log
- `c3agent.exe` commit/hash: `66eb7b1`, distribution SHA-256 `5BE2D0450CE231BCF92ABA509E79AD1B885363C079DF87DC2657487D27A446E8`
- Controller protocol: v8, server v0.8.0

This file belongs only to this match. Do not add later-match events here.

## Technical prelude

The human launched the game and entered the map; C3Agent attached to
`cossacks.exe` PID 20188. This was the first full match with the deterministic
external DAG executor, explicit `economic`/`free` Peasant modes, plan-relative
building handles, and rally-point steps introduced in v0.8.0. The injected DLL
remained an atomic bridge; orchestration and worker policy ran in the external
`c3agent.exe` process.

Before the strategic game began, a live smoke plan proved the new executor:
Town Hall and Mill were built in parallel, infinite Peasant production and a
Food rally were assigned to the Town Hall, the Mill's Food upgrade was
researched, and Storehouse then Market were constructed in dependency order.

## Timeline and decisions

- Opened with the verified Town Hall plus Mill plan, then Storehouse and Market.
  The first Town Hall continuously produced Peasants and rallied them toward the
  Mill fields.
- Followed the user's requested continuation: built two more Town Halls, a
  Blacksmith, two Barracks, and an Academy. All three Town Halls received
  infinite Peasant queues; both Barracks received infinite Dutch Musketeer
  queues.
- Researched the mandatory Mill +140% Food, Blacksmith +100% fields/Food, and
  Academy +100% Wood upgrades. Also ordered the first Dutch Musketeer attack
  and armor upgrades.
- Built correctly typed Gold, Iron, and Coal Mines on matching deposits with 25
  requested builders each. The Gold Mine's first capacity upgrade was verified;
  later Mine/Academy research was partially blocked by resource shortages and
  was not cleanly re-verified before combat.
- Built eight Houses in parallel, raising population capacity from 600 to 800.
- Built a Diplomatic Center, ordered exactly 15 Grenadiers, and initially set
  Runda\u0161irs to infinite production. Cancelled the infinite mercenary queue
  after Gold upkeep became negative and bought replacement Gold at the Market.
- Built two Stables with infinite Dragoon production.
- Switched the explicit worker policy from Wood to a Wood/Stone split and then
  to Stone as the construction bottleneck changed. Market trades converted
  excess Iron, Coal, Food, and Wood into the current build resource.
- The first mass assault sent 294 combat units toward a Bavarian Town Hall. It
  reduced the enemy base but exposed that infantry and cavalry alone were too
  slow against buildings.
- Built two Artillery Depots. One produced three Cannons followed by infinite
  Mortars; the other produced infinite Cannons.
- Detected a real `under_attack` state near the base and redirected roughly 101
  available combat units to the closest Grenadiers and Towers. The defense held.
- Regrouped about 158 Musketeers, 33 Dragoons, and the growing siege train.
  Destroyed a 20,000-HP Tower, then the remaining Bavarian Town Hall, and
  continued through Barracks, Mines, and the residual base.
- The final observed strike group had 102 escort units and 28 siege units. Five
  seconds after ordering the attack on the last visible economic target, the
  engine reported `match_result=won`.

## User corrections

- The match directive was to continue from the tested opening with two
  additional Town Halls, Blacksmith, two Barracks, Academy, and then continue
  through the established playbook.
- Previously recorded rules were applied: three total opening Town Halls,
  infinite production from completed production buildings, compact placement,
  correct Mine type per deposit, 25 requested builders, mandatory economy
  upgrades, finite Grenadiers, and artillery or Grenadiers for building damage.

No manual tactical correction was required while the match was still running;
the user let the controller and agent play through to the engine-declared
victory. The post-match economic review, however, substantially changed the
assessment of the game:

- Approximately twelve safe deposits were available around the base, but the
  agent occupied only three. All safe nearby deposits must be claimed as soon as
  possible after the opening; deposit coverage has priority over upgrading the
  first few Mines.
- The economy held enough resources for second, third, and fourth Stables, but
  the agent failed to convert that stockpile into production. Unspent resources
  are lost tempo: every large surplus must be invested or traded toward an
  immediate investment.
- All three Town Halls must be complete by game time 2:00. Reaching the third
  only around minute 7 made the entire opening several minutes too slow.
- Famine remained active during the closing minutes and the agent ignored it.
  It should have planted fields, bought Food immediately, and built another Mill
  when the original food cluster could no longer support the state.

## Agent mistakes

- **The largest economic failure was Mine coverage:** the base had roughly
  twelve nearby deposits and only three were occupied. The agent incorrectly
  treated one Gold, one Iron, and one Coal Mine as a completed objective and
  even began capacity research before claiming the remaining deposits. This
  discarded most of the safe early mining income. Recovery did not happen
  before victory. The next controller loop must count deposits, create a claim
  plan for every safe one, and postpone Mine upgrades until that plan is active.
- **The opening missed its central timing:** the third Town Hall completed near
  minute 7 instead of by 2:00. The plan waited on sequential infrastructure and
  then reacted late to scaled resource cost. The required correction is a hard
  2:00 deadline, maximum construction crews, and immediate Market trades rather
  than passive saving.
- **Resources were hoarded instead of converted into army production:** the
  agent could afford two, three, and then four Stables but built only two. A
  stockpile without an explicit reserve purpose is lost production time. Each
  macro observation must immediately spend surplus on the best marginal queue,
  upgrades, Mines, housing, fields, or trade into the current bottleneck.
- **Famine was ignored during the final minutes.** The army won despite ongoing
  economic damage, not because the economy was healthy. The agent neither kept
  enough fields planted nor bought emergency Food nor built a second Mill.
  Famine must preempt ordinary macro actions and trigger all three recovery
  options as needed, with confirmation that the hazard cleared.
- The third Town Hall was queued without reserving for its escalated cost. It
  stalled at 6,300 Wood and 6,300 Stone until Market trades were made. The
  planner needs prospective cost and reserve telemetry before accepting the next
  expensive same-type building.
- A combined House/research plan reached 9 of 11 completed steps and retained a
  generic `game rejected` last error after temporary resource failures. The
  executor recovered partially, but status did not identify the exact remaining
  strategic steps clearly enough. Step-local rejection reason, cost deficit, and
  automatic retry evidence need to be exposed.
- The economy micro was launched through short-lived manual MCP processes during
  this test. When the process exited, its worker policy naturally stopped even
  though the game continued. This is correct for the external architecture, but
  the play harness must keep one MCP server process alive for the whole match.
- Starting a second C3Agent client while the long-lived economy client held the
  bridge produced a misleading `older controller; restart game once` message.
  The real cause was competing pipe clients, not an old injected controller.
  Single-owner enforcement and an explicit `controller busy` diagnostic are
  required.
- Idle Peasants still rose to 43 and later roughly 188 while all three Town Halls
  produced continuously. A manual gather order sent 163 workers to Stone. Even
  while the server is alive, the optimizer must catch explosive worker growth
  faster and report assignment throughput/backlog.
- Continuous three-Town-Hall production grew the economy beyond 300 Peasants
  without a strategic workforce target. Infinite queues are the requested
  default, but the agent needs a deliberate late-game population mix and a
  warning when Peasants crowd out military production.
- The first attack preceded sufficient siege production and spent too much army
  value grinding buildings. Artillery Depots should have been planned before
  the first base assault once the enemy field army was contained.
- Infinite Runda\u0161ir production was left active long enough to drive Gold
  income to approximately -1,830 with only about 1,733 Gold in stock. It was
  cancelled before rebellion, but upkeep projection should be checked before an
  infinite mercenary queue is issued.

## Engine and MCP behavior

- The v0.8.0 DAG executor successfully resolved `building_step_id` references,
  ran independent builds in parallel, and executed research, production, rally,
  and dependency steps against the buildings it created.
- Correct Mine construction on Gold, Iron, and Coal deposits succeeded. Mine
  worker assignment and the first Gold capacity upgrade worked without the
  invalid cross-resource Mine behavior seen in the first playtest.
- Large group movement and attack orders were accepted; transparent chunking
  avoided the old 256-handle failure.
- `under_attack` was visible in live state and enabled a defensive reaction.
  The human observed the in-game famine state during the final minutes, but the
  agent loop neither surfaced it in its active decisions nor reacted to it. This
  is a monitoring/control-loop failure even though protocol v8 exposes a famine
  hazard. No mercenary rebellion or ammunition exhaustion was observed. A
  resource shortage also occurred, but plan status surfaced it only as a
  generic rejection rather than a structured missing-resource notification.
- No crash, access violation, or game hang occurred.
- Immediately after victory, the live state later reset to `in_progress` at
  game time 7.286 with zero population, consistent with leaving the completed
  match state. Result evidence therefore must be persisted by C3Agent at the
  transition to `won`/`lost`, not queried only after the result screen changes.

## Economy and production

The final economy used three Town Halls, Mill and fields, Storehouse, Market,
Blacksmith, Academy, only three purpose-built Mines out of approximately twelve
safe nearby deposits, eight additional
Houses, two Barracks, two Stables, one Diplomatic Center, and two Artillery
Depots. Population capacity reached 800. The mandatory economy upgrades were
completed, and Dutch Musketeers received at least their first attack and armor
research orders.

Production was continuous for Peasants, Musketeers, Dragoons, and siege units.
Grenadiers remained finite at 15. The match proved the build/production DAG, but
the third Town Hall was roughly five minutes late, nine nearby deposits were
left unused, affordable extra Stables were never constructed, famine was not
resolved, worker allocation required a large manual correction, and research
plans need better resource-aware completion reporting.

## Combat

The army transitioned from Musketeer/Dragoon mass to a combined force with
Grenadiers, Cannons, and Mortars. The first infantry-heavy push was inefficient
against the base. After artillery arrived, the controller destroyed a Tower,
the remaining Town Hall, production buildings, and the residual economy. At the
last targeting checkpoint, the observation showed four visible enemy buildings
and no visible enemy units; the selected Gold Mine was the next target.

The final attack status recorded 102 escort units and 28 siege units. The next
sample returned victory before further target selection was necessary.

## Result and evidence

The decisive live sample was:

```text
PHASE eurgol#1081288288 building=True hp=2500/2500 escort=102 siege=28 EB=4 EU=0
T+5s result=won own=603 enemy=36+13 attack=False pop=554/800
```

`match_result=won` is the authoritative engine result. The differing enemy
counts come from two observation layers sampled at slightly different times;
neither overrides the result flag. The human did not need to declare victory
manually.

## Requirements for the next revision

1. Make deposit coverage a first-class macro objective: enumerate every safe
   nearby deposit, claim all of them before routine Mine upgrades, and report
   claimed/available/under-construction counts.
2. Add a hard three-Town-Halls-by-2:00 opening deadline with maximum builder
   attachment, prospective cost calculation, and immediate Market recovery.
3. Add a spend-pressure decision: identify unexplained stockpiles, trade small
   deficits immediately, and keep adding the best marginal military producer
   (including third/fourth Stables) while it is affordable.
4. Make famine the highest-priority economy emergency: buy Food, plant fields,
   add a Mill when required, assign viable Food workers, and verify clearance.
5. Enforce one live C3Agent bridge owner and return `controller busy` for a
   second client instead of the false old-controller diagnosis.
6. Persist the last terminal match result and its timestamp so result evidence
   survives transition back to the menu or a new session.
7. Add step-local plan errors with missing resource, required amount, retry
   count, and the exact blocked dependency.
8. Improve worker-micro assignment throughput and expose idle backlog; keep Mine
   vacancies and construction assistance ahead of resource gathering.
9. Add a strategic workforce warning/target without silently cancelling the
   user's requested infinite Town Hall queues.
10. Add prospective escalating building costs and resource reservations to plan
   inspection.
11. Plan siege production before the first committed base assault and project
   Diplomatic Center upkeep before enabling infinite mercenary production.
12. Expand structured event capture for missing resources/ammunition, famine,
   rebellion, and peace-border danger; `under_attack` is already observable.
