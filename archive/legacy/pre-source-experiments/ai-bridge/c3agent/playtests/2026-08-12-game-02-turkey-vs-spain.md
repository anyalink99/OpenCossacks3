# C3Agent playtest 02 - Turkey vs Spain

- Date: 2026-08-12
- Result: victory
- Human player: slot 0, blue, team 2, Turkey (`country_id=10`)
- Enemy: slot 4, orange, team 1, Spain AI (`country_id=15`)
- Settings: skirmish, fog disabled, 15-minute peace time
- Controller during match: protocol v4
- Final game time: 1135.82 seconds (18:55.82)

This file belongs only to this match.

## Technical prelude

The user launched the match manually. C3Agent attached to PID 19616. The
simulation remained unpaused for the full match.

## Opening and economy

The opening used 12 Peasants on the first Town Hall and 6 on the Mill, followed
by Storehouse, Market, second Town Hall, Blacksmith, and third Town Hall. All
three Town Halls entered native infinite Peasant production. Market trades
converted genuine surpluses into current build bottlenecks.

Mandatory upgrades completed:

- Mill `turmil.1`: +140% Food gathering;
- Blacksmith `turbla.1`: +100% fields/Food efficiency;
- Academy `turaca.8`: +100% Wood gathering.

Two Turkish Barracks ran infinite `archertur`. Archer attack and defense were
upgraded. An Artillery Depot produced Cannons and a Diplomatic Center produced
mercenary Grenadiers.

The economy outgrew the AI, but worker control remained poor. At victory there
were 199 Peasants and 91 idle. Only 34 had Food orders, 31 Wood, 43 Stone, and
five workers occupied the sole owned Gold Mine. This is a major macro failure
despite the victory.

## User corrections

1. The 15-minute peace period and its lethal border must be read from game
   state. The user warned at about 12:52, with more than two minutes remaining.
2. Every deposit needs its matching Mine: Gold on Gold, Iron on Iron, Coal on
   Coal. The map had many deposits; failed construction was an MCP defect.
3. Remote resource work needs a nearby Storehouse or Town Hall. Prefer the
   cheap Storehouse. Three Town Halls are the normal opening; a fourth belongs
   to late game.
4. A deterministic microcontroller needs a compact way to receive many planned
   commands and carry opening dependencies such as Storehouse -> Market ->
   second Town Hall, reducing token and reaction overhead.
5. Peace borders constrain buildings as well as units and need explicit
   telemetry/validation.
6. During the assault the user ordered immediate capture of enemy Mines.

## Agent mistakes and recovery

### Premature offensive order

At game time 757 the agent sent about 120 Archers and one Cannon toward Spain
without checking peace time. Leading units reached roughly `x=-43`; the user
intervened before the lethal boundary. All combat units were recalled to
`(-72,70)`, and offensive orders were withheld until after 15:00.

Protocol v5 now exposes native peace state and normalized remaining seconds
and emits a macro alert. A post-match engine-script audit found the exact
`gScanGrid` ownership rule; `territory_status` now exposes it and commands are
rejected only when their destination or target is beyond the lethal enemy
border. Attacks on own or neutral territory remain legal during peace.

### Mine construction failure

`build_mine` identified Coal and Iron deposits correctly, including Coal at
`(-85.5,61.5)` and Iron at `(-91.5,82.5)`, but returned
`no_legal_build_site`. Only Gold at `(-113.5,88.25)` was mined.

Root cause: after deriving the correct Mine SID from the resource handle, the
controller ran a generic collision test that treated the deposit itself as an
obstruction. Protocol v5 removes this false precheck and delegates exact typed
construction to the native construction path. Generic Mine SIDs remain
forbidden.

### Missing drop-off buildings

Workers were sent to Wood around `(-98,58)` and Stone around `(-98,72)` without
making drop-off proximity a verified invariant. An explicit late Storehouse at
`(-101,73)` was rejected as occupied and was not retried before combat.

The Playbook now requires a verified nearby Storehouse or Town Hall for every
remote cluster and rejects a fourth early Town Hall as the default solution.

### Unbounded Diplomatic Center queue

The Diplomatic Center entered infinite Grenadier production. `stop_units` was
incorrectly assumed to cancel production; `observe_queues` proved it did not.
Population reached 550/550 and Gold upkeep reached 6420 against income 65.
Repeated Market trades prevented rebellion until victory.

Required follow-up: implement explicit production queue cancellation. Never
treat `stop_units` as a queue command.

### Housing and idle labor

Housing was reactive instead of beginning before 80%. Four late Houses were
added. Idle Peasants repeatedly exceeded 40 and reached 91 at victory.
Continuous three-Town-Hall production needs deterministic worker distribution
and housing scheduling.

## Notifications verified

`poll_events` exposed attack alarms with position, missing housing, missing
Iron, inability to shoot without Coal/Iron, upgrade/building completion, and
building destruction. Famine and mercenary rebellion remained false, while
resource-flow telemetry clearly showed the rebellion risk.

## Combat and Mine capture

After 15:00, more than 217 Turkish Archers, Cannons, and rapidly produced
Grenadiers advanced. Spanish Pikemen fell from 107 to 72, then to 9. Three
groups received direct capture orders against two Gold Mines and one Iron Mine.
The Mines disappeared from the enemy list but did not appear in the own-Mine
list, so capture/ownership transition telemetry remains ambiguous.

Cannons initially could not fire because Coal reached zero. Market purchases
restored Coal and Iron. The final all-army attack destroyed the effective
Spanish force and enough critical objects to trigger victory.

## Result evidence

Final `macro_status`:

```text
match_result=won, victory_state=1, game_time=1135.82
own objects=574, Spanish objects=26, Spanish result=lost
food=12840 wood=5890 stone=2669 gold=6210 iron=450 coal=406
population=550/550
```

There was no allied army protecting the agent in this match.

## Implemented immediately after the match

1. Protocol v5 peace telemetry and coordinate-aware lethal-border guard.
2. Correct typed-Mine construction without the false generic deposit collision
   rejection.
3. `execute_batch`: up to 32 sequential allow-listed operations with ordered
   native results, as the transport layer for deterministic opening plans.
4. Playbook rules for peace, the three-Town-Hall early limit, verified
   Storehouses, and strict deposit/Mine type matching.
5. Exact peace-border point queries and native command guards based on the
   game's own scan-grid ownership rule.

## Next revision priorities

1. Add true queue cancel/replace.
2. Add persistent dependency-aware opening plans above `execute_batch`.
3. Expose Mine ownership/capture transitions explicitly.
4. Automate idle-worker distribution, Storehouse placement, and housing.
