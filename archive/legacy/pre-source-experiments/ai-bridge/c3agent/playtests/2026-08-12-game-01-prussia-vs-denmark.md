# C3Agent playtest 01 — Prussia vs Denmark

- Date: 2026-08-12
- Result: victory
- Human player slot: 0
- Agent nation: Prussia (`country_id=8`)
- Enemy: orange Denmark (`player_index=4`, `country_id=14`)
- Mode: live single-player skirmish without fog of war
- Controller: C3Agent protocol v2; game still had the previous injected DLL revision

This file records the first complete match played through C3Agent. It keeps
the actions, mistakes, user corrections, observed engine behavior, and the
requirements derived for the next revision. Later matches must receive their
own file instead of rewriting this one.

## Technical prelude

Early controller revisions executed DWS mutations from `TDWSScriptEvalThread`.
Constructing the Market could race the renderer/spatial lists and caused
repeating access violations. The bridge was changed to dispatch synchronous
DWS evaluation through the Cossacks main window/simulation thread. After that
change this complete match ran without a game crash.

The build used during the match already supported observation, movement,
attack, gathering, construction, trading, rally points, finite and infinite
production, listing options, listing upgrades, and research. The running game
had an older controller hash, so short-lived MCP processes occasionally
reported `Cossacks contains an older c3agent controller; restart the game
once`. Retrying the same safe command normally connected to the existing pipe.

## Opening and economy

The intended opening was based on the user's standard build:

1. Twelve peasants began the first Town Hall.
2. Six peasants built the Mill.
3. Storehouse and Market followed.
4. A second and then a third Town Hall were built, using Market trades when
   necessary.
5. All three Town Halls enabled infinite Peasant production.
6. Blacksmith, Cathedral, Stable, 17th-century Barracks, and Academy followed.
7. Additional Barracks and Stables were built and placed on infinite
   Musketeer and Dragoon production.

Main completed buildings and handles used during the session:

| Object | Handle | Position |
|---|---:|---:|
| Town Hall 1 | `1179269408` | `(-78, -65)` |
| Town Hall 2 | `1119777600` | `(-103, -97)` |
| Town Hall 3 | `1173623520` | `(-49, -55)` |
| Mill | `1124160624` | `(-88, -80)` |
| Initial Storehouse | `1061149728` | `(-93, -60)` |
| Market | `1119773120` | `(-67, -77)` |
| Blacksmith | `1195453696` | `(-41, -45)` |
| Cathedral | `1133437856` | `(-23, -29)` |
| Academy | `1172292144` | `(-95, -11)` |
| Artillery Depot 1 | `1023620768` | `(15, -50)` |
| Artillery Depot 2 | `1208494864` | `(15, -80)` |
| Diplomatic Center project | `1491966960` | `(15, -110)` |

The Cathedral was not required for the 17th-century Barracks. Treating it as
a Barracks prerequisite would be a strategy error. It is useful for other
development paths, including the ordinary 18th-century transition.

## Critical mine error

The agent constructed `eurgol` on gold, iron, and coal deposits. The native
`build` command validated that the Peasant could build the requested SID, but
did not validate that a Mine SID matched the underlying deposit type. This
created Gold Mines on Iron and Coal deposits — something a normal player
cannot do through the interface.

This invalidated the intended ore balance: Gold income became excessive while
Iron and Coal remained scarce and repeatedly had to be bought at the Market.
It is both a gameplay bug and an integrity bug in the MCP.

Required correction:

- expose a `build_mine` command that accepts a deposit handle, not an arbitrary
  Mine SID and coordinates;
- derive `eurgol` / `euriro` / `eurcoa` from the observed deposit type;
- reject generic `build` attempts to place any Mine unless a matching visible
  deposit is present under the target position;
- return the deposit handle and validated resource type in the result.

## Field overcrowding and worker distribution

All three Town Hall rally points were initially set to the single Wheat field
around the Mill. Continuous production created 294 Peasants, of which 218
were confirmed to have `order.type=0`; the user observed about 216 idle units
standing on the field. A field is practically useful for roughly twenty
workers, not hundreds. The crowd rapidly exhausted available crop work and
created a large idle mass.

Correction during the match:

- six dense forest clusters were identified;
- six Storehouse projects were created with eight builders each;
- 177 idle Peasants were initially distributed across the forests;
- two failed gather batches were retried, assigning another 61;
- all three Town Hall rally points were moved from the field to different
  forests;
- later completed builders were repeatedly returned to Wood gathering.

The Academy upgrade `pruaca.8` (Wood gathering efficiency +100%) was
researched. After that upgrade, sending the large surplus to Wood was the
correct economic decision.

Future behavior:

- keep about twenty effective workers around one Mill/field unless more fields
  are planted;
- use the Mill's field-planting production option when food capacity is low;
- check idle Peasants every macro cycle;
- distribute surplus workers across several resource clusters and nearby
  Storehouses;
- after a construction project completes, immediately reassign its builders;
- expose field capacity, current field workers, and Mill field-production
  state in `macro_status`.

## Storehouse built in enemy territory

The forest-site search optimized tree density, resource clearance, and
distance from existing friendly buildings. It did not consider enemy
positions, enemy influence, route safety, or territory.

It selected `(46, -57)` for Storehouse handle `1090656384`. The orange base
occupied approximately `x=70..123`, `z=-72..-110`; its army included Pikemen,
Diplomatic Grenadiers, Reiters, Cuirassiers, and 18th-century Musketeers. The
new Storehouse was therefore placed on the approach to the enemy base.

Enemy units attacked or displaced the exposed builders and workers and the
Storehouse changed ownership. The agent first saw it as an own building and
later observed the same handle in the orange building list. Peasants sent to
that eastern forest were endangered. Forty-three idle or dangerous-position
Peasants (`x>20`) were recalled to safe northern and north-western forests.

Required correction:

- construction placement must include an enemy-threat radius and route-risk
  penalty;
- do not place economic buildings closer to a visible enemy base than to the
  friendly base unless explicitly establishing a defended forward base;
- verify ownership and builder survival after construction begins;
- prefer the nearest valid compact location around the selected builders to
  minimize walking time;
- provide a `find_build_site` / `build_near` command that uses real placement
  validation and reports why candidates were rejected.

## Population limit error

Production eventually stopped because housing capacity was exhausted. The
MCP exposed neither current occupied population nor the capacity, and it did
not expose a production queue block reason. The agent learned about the limit
only from the user.

Twenty Prussian Houses were then constructed with three builders each. They
provided approximately 500 additional population capacity and production
resumed.

Required correction:

- expose `population.used`, `population.capacity`, and remaining room;
- expose `queue.blocked_reason`, including population, resources, capture
  pressure, and full internal queue;
- start Houses before capacity exceeds roughly 75–80%;
- account for population capacity supplied by Town Halls, Barracks, Stables,
  18th-century Barracks, and Houses.

## Research performed

The Academy was used for:

- `pruaca.8` — Wood gathering efficiency +100%;
- `pruaca.13` — firearm damage +10%;
- `pruaca.14` — firearm damage +15%;
- `pruaca.31` — firearm rate of fire +30%.

The agent initially attempted an Austrian SID (`ausaca.8`) before correcting
the country prefix to Prussia. `available_upgrades` was added to remove this
guessing. Its DWS output originally failed because an upgrade effect value is
a Float and was passed directly to `IntToStr`; the source has now been fixed
to use `Round`, but the fixed controller was not live-loaded during this
match.

Future research behavior:

- inspect the Academy, Blacksmith, Mill, Mines, Barracks, Stables, Artillery
  Depots, and Town Halls for available upgrades;
- research field planting/capacity and food-gathering upgrades when food is
  limiting;
- upgrade Mine capacity and refill free Mine slots;
- research unit-specific Barracks and Stable improvements, not only global
  Academy firearm upgrades;
- preserve minimum Iron and Coal ammunition reserves before buying upgrades.

## Recruitment-building economics

Three 17th-century Barracks and three Stables were eventually built. All were
placed on infinite Musketeer or Dragoon production. The decision to add a new
production building was not based on current scaling cost or output per game
second; it followed a fixed plan.

The correct rule is marginal production value:

- compare the current cost of the next Barracks, Stable, Diplomatic Center,
  and Artillery Depot through `available_options`;
- compare the training time and useful unit output added by one more queue;
- prefer the cheapest useful additional queue when, for example, the next
  Barracks has become much more expensive than the next Stable;
- include the resource composition of the cost and current surpluses, not only
  a summed nominal price;
- build the Diplomatic Center early: its mercenaries train extremely quickly,
  and Grenadiers provide an early building-destruction capability;
- trade surplus resources for the bottleneck needed by the selected plan.

## Combat

The first major attack used approximately 242 Musketeers. Ninety-three
Dragoons were added as the supporting wave. Military rally points were moved
toward a staging location and reinforcements were periodically reissued an
attack-move order.

The orange army initially exposed roughly 220 non-building units. After the
first engagement it fell to 98, then 46, then seven, and finally zero. The
agent repeatedly bought Iron and Coal because the invalid Gold Mines produced
large Gold income but not the ores required for firearm ammunition.

All visible orange Peasants were killed. Four enemy Mines were captured.
During this match the agent first tried to send Peasants with `gather` to the
Mines. The user clarified the actual rule: any eligible ordinary combat unit
can capture a Mine by approaching it; Peasants and artillery are not
capturers. Dragoons were then sent directly to the remaining Mines.

## Siege error and victory

The agent ordered large Musketeer groups to attack the two Danish Town Halls.
The command was reported as accepted, but the units arrived inside the enemy
base and returned to `order.type=0`; the Town Halls remained at full HP.
Ordinary Musketeers and Dragoons could not perform the required destruction.

The user explained that some buildings require artillery or Grenadiers. An
Artillery Depot was built. A finite order for six Bombards (`mortar`) was
accepted by the MCP but produced nothing. Switching the same Depot to native
infinite production worked immediately. A second Artillery Depot was built
and also placed on infinite Bombard production.

Five Bombards were divided between the Town Halls. Their shots damaged the
centres, and the user confirmed victory after the final destruction. A
Diplomatic Center had also been started to produce very fast mercenary
Grenadiers, but the Bombards completed the siege first.

Required correction:

- report whether selected units can attack the target object;
- expose the actual production queue after a `produce` command;
- distinguish “command serialized” from “order entered the building queue”;
- prefer early Diplomatic Grenadiers or artillery before a base siege;
- know which buildings are capturable, which require destruction, and which
  weapon classes can destroy them.

## Victory detection error

After the user confirmed victory, `session_state` still returned:

```json
{"in_live_match":true,"game_time":2542.86}
```

The engine exposes `gPlayer[plInd].victorystate` (`none=0`, `win=1`,
`lose=2`), but protocol v2 did not read it. The agent therefore could not know
that the match had ended.

Required correction:

- expose the local player's victory state;
- expose every player's existence/victory state and team;
- distinguish gameplay, end-game statistics, replay, and menu stages;
- make `session_state.match_result` equal `in_progress`, `won`, `lost`, or
  `unknown`.

## Tooling gaps observed

Priority zero:

1. Population used/capacity and production block reasons.
2. Player color, team, diplomacy, existence, and victory state.
3. Actual production/research queues and their progress.
4. Safe Mine construction bound to a matching deposit handle.
5. Idle/building/gathering worker aggregates and Mine occupancy/capacity.
6. Ability validation for attacks against buildings.
7. Compact threat-aware building placement.

Priority one:

1. Resource income and consumption rates.
2. Field count, field capacity, Mill planting queue, and food workers.
3. Upgrade summaries for all owned research/production buildings.
4. Unit-production comparison using current scaling cost and training time.
5. Incremental/delta observation instead of repeatedly paging through more
   than 700 own objects and more than 2,000 resource nodes.
6. Events for construction completion, new idle units, changed ownership,
   completed research, exhausted fields, and stopped queues.

## Strategy rules retained for the next match

1. Standard start targets three Town Halls quickly.
2. Keep all Town Halls producing Peasants until the economic target is met,
   while continuously creating housing ahead of the cap.
3. Use about twenty workers on one active Mill field; plant additional fields
   instead of stacking hundreds of workers on an exhausted one.
4. Research Wood gathering early, then distribute surplus Peasants across
   several forests with nearby Storehouses.
5. Build densely at the nearest valid location to the selected builders.
6. Check idle Peasants frequently and immediately assign them to the current
   bottleneck resource.
7. Build correct Mines on every deposit, upgrade their capacity, and refill
   free slots.
8. Build Market early and exchange genuine surpluses for planned bottlenecks.
9. Choose additional Barracks/Stables/Diplomatic Centers by marginal cost per
   added useful production queue.
10. Build a Diplomatic Center relatively early because its combat units train
    quickly and Grenadiers can help destroy buildings.
11. Research economic upgrades and unit-specific Barracks/Stable upgrades,
    not only Academy upgrades.
12. Maintain ammunition reserves before committing a large firearm army.
13. Kill exposed enemy Peasants, capture Mines with combat units, and bring
    Grenadiers or artillery before trying to finish a fortified base.
14. Continue until the engine reports victory, not merely until the visible
    enemy army is gone.

## Chronological action summary

This condensed sequence is the durable action log for the match. The thematic
sections above retain the evidence and consequences.

1. Connected the controller, observed the Prussian starting state and nearby
   resources, and selected the initial Peasant groups.
2. Ordered the first Town Hall with twelve builders and the Mill with six,
   then constructed the first Storehouse and Market.
3. Used Market trades to satisfy the opening bottlenecks, constructed Town
   Halls two and three, enabled infinite Peasant production, and pointed all
   three rally locations at the initial Wheat field.
4. Constructed ore buildings on visible deposits. This was the illegal phase:
   arbitrary `eurgol` was used on Gold, Iron, and Coal deposits because the MCP
   did not bind the selected Mine to the deposit type.
5. Added Blacksmith, Cathedral, Academy, Stable, and 17th-century Barracks,
   followed by more Barracks and Stables. Enabled infinite Musketeer and
   Dragoon production.
6. Tried the Austrian upgrade SID `ausaca.8`, then inspected/fixed nation SIDs
   and researched Prussian Wood and firearm upgrades.
7. Observed the huge Peasant mass after the user reported approximately 216
   idle workers. Confirmed 218 Peasants with no active order, selected several
   forests, began six Storehouses, distributed workers, retried failed gather
   batches, and moved all Town Hall rally points away from the exhausted field.
8. One selected Storehouse site was `(46, -57)`, on the approach to the orange
   base. Orange Pikemen, Grenadiers, Reiters, Cuirassiers, and Musketeers
   attacked or displaced the exposed builders/workers. The Storehouse changed
   ownership. Forty-three Peasants in the dangerous eastern area were recalled
   to northern and north-western forests.
9. Learned from the user that population capacity was already exhausted.
   Constructed twenty Houses in parallel and restored production.
10. Built correct additional production infrastructure where possible,
    maintained Musketeer/Dragoon queues, repeatedly reassigned completed
    builders, and bought Iron/Coal for firearm ammunition.
11. Formed and sent the first army of roughly 242 Musketeers, reinforced it
    with roughly 93 Dragoons, refreshed attack-move orders, killed the orange
    field army and exposed Peasants, and sent combat units to capture Mines.
12. First attempted to interact with enemy Mines using Peasants and was
    corrected: ordinary eligible combat units capture Mines; Peasants and
    artillery do not.
13. Ordered Musketeers to attack the Danish Town Halls. The MCP accepted the
    command, but the infantry became idle at the targets and caused no useful
    siege damage.
14. Constructed an Artillery Depot and requested six Bombards with a finite
    production command. The request was accepted but no queue/output appeared.
    Switched to native infinite Bombard production, which worked, then built a
    second Depot and repeated it.
15. Began a Diplomatic Center for rapid Grenadier access, split five produced
    Bombards between the two Town Halls, destroyed the remaining centres, and
    received the user's victory confirmation.
16. Queried session state after victory. It still reported a live match and no
    outcome because protocol v2 did not expose `victorystate`.

## Complete mistake ledger

| Mistake | Consequence | Permanent correction |
|---|---|---|
| Early DWS mutations ran on a worker thread | Repeating access violations around Market construction | Dispatch every observation/action synchronously on the game window/simulation thread |
| Generic construction bypassed the native placement check | Invalid placements could reach the simulation | Run `_misc_CanPlaceBuilding` with a construction dummy before creating a building |
| Arbitrary `eurgol` was accepted on every ore type | Impossible Gold Mines on Iron/Coal, false resource balance | Reject Mine SIDs in generic construction; derive type through `build_mine(deposit_handle)` |
| All Town Halls rallied to one field | 218 observed idle Peasants and exhausted local food work | Cap one field near twenty workers, plant more fields, inspect idle workers every macro cycle |
| Storehouse placement ignored enemy influence | Orange forces attacked/displaced builders; Storehouse changed owner; workers required emergency recall | Nearest-worker placement plus visible-enemy safety check and post-build ownership verification |
| Housing was not observable or planned | Unit production stopped until twenty Houses were added | Expose exact used/effective capacity and alert before 80% |
| Guessed an Austrian upgrade SID for Prussia | Rejected/wasted research attempt | Discover upgrades from the actual building and country before research |
| Cathedral was treated as part of a generic Barracks path | Unnecessary early cost for a 17th-century Barracks plan | Record that Cathedral is not a 17th-century Barracks prerequisite |
| Extra Barracks/Stables followed a fixed count | Production investment ignored escalating building prices | Compare marginal cost and useful queue throughput before every additional recruitment building |
| Peasants were initially used for Mine capture | No capture | Use eligible ordinary combat units; keep Peasants and artillery out of capture assignments |
| Musketeers were ordered to finish Town Halls | Accepted command produced idle infantry and no siege progress | Prepare Grenadiers or artillery before the finishing attack |
| Finite Bombard order was trusted after an "accepted" result | No Bombards appeared until infinite mode was used | Inspect the real native queue after every production command |
| Victory was inferred only from the battlefield/user | MCP still called the finished match live | Expose engine `victorystate` and per-player results in session state |

## Outcome

The bridge proved that an agent can execute a complete Cossacks 3 match
through native game commands without clicking the UI. The victory required
several user corrections because protocol v2 exposed objects and primitive
orders but not the macro state, legality guarantees, or strategic rules needed
for autonomous play. The next revision must move those checks into the MCP and
a deterministic macro controller instead of relying on conversational memory.

## Post-match user debrief

The final debrief added four mandatory rules that were not executed reliably
in this match:

1. Research the Mill **+140% Food gathering**, Academy **+100% Wood
   gathering**, and Blacksmith **+100% field count and Food efficiency**
   upgrades as early as access and resources permit. They are core opening
   investments, not optional efficiency research.
2. Every completed unit-producing building must immediately start a useful
   native infinite queue. In particular, each of the first three Town Halls
   must begin infinite Peasant production as soon as that individual Town Hall
   completes, with the queue verified rather than inferred from acceptance.
3. The control loop must see the same alerts as the human UI: attack/capture,
   famine, exhausted Gold and mercenary rebellion, missing construction
   resources, and missing Gold/Iron/Coal for firing.
4. Alerts must lead to a concrete response and be recorded. Famine means units
   are already dying; failed Gold upkeep can turn mercenaries hostile; firing
   warnings mean the combat plan lacks ammunition rather than merely showing a
   harmless message.

These requirements led directly to protocol v4 `poll_events`, persistent
famine/rebellion/attack fields, resource income/upkeep telemetry, macro alerts,
and the revised autonomous Playbook.
