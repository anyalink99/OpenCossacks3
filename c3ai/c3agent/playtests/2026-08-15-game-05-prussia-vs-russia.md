# C3Agent playtest 05 - Prussia vs Russia

- Date: 2026-08-15
- Result: defeat
- Human player slot: 0
- Agent nation: Prussia
- Enemy players: Russia, normal AI
- Map/settings/fog: tiny random map, default fog, no peace time
- `c3agent.exe` commit/hash: `e14c191` plus uncommitted protocol 16 work
- Controller protocol: 16

This file belongs only to this match. Do not add later-match events here.

## Technical prelude

The game was launched and the random-map match was created entirely through
process control and injection. No screenshot, mouse, or keyboard input was used.
The real Cossacks process was PID 11004. A persistent external `c3agent.exe`
session owned the deterministic opening plan.

The first server process hung while serializing `available_upgrades` for the
Mill. The game remained alive, but the external process had to be restarted and
its in-memory plan reconstructed. An experimental background-cadencer request
reported `cadencer_active=true` while game time remained frozen at 271.829; it
was disabled and must not be treated as working background simulation.

## Timeline and decisions

- The initial parallel plan built the first Town Hall with 12 Peasants and the
  Mill with 6, then a Storehouse, Market, and second Town Hall.
- Every completed Town Hall entered native infinite Peasant production. The
  first two rallied Peasants to the Mill area.
- The opening initially queued the third Town Hall without first financing its
  scaled 6300 Wood / 6300 Stone cost. It repeatedly failed while resources were
  insufficient.
- At approximately 6:10, the user corrected the opening rule. The agent sold
  all 5000 starting Coal and 4500 of 5000 starting Iron. The four Market trades
  bought 5679 Wood and 5594 Stone, leaving 500 Iron and 0 Coal.
- The third Town Hall was then accepted and completed with 25 requested
  builders. Its infinite Peasant queue and Food rally were installed. The +140%
  Mill Food upgrade `eurmil.1` completed.
- A Blacksmith, its field-capacity upgrade, an Academy, and the +100% Wood
  upgrade were queued, but the Blacksmith placement had not succeeded before
  defeat.
- At 8:06, construction of a correctly typed Coal Mine on deposit 1145561104
  was accepted. Although 25 handles were requested, only 6 were accepted.
- An immediate attempt to attach up to 25 builders to that Mine faulted inside
  DWS with access violation `0xc0000005`.
- At game time 488.307 the authoritative state was `match_result=lost` and
  `victory_state=2`.

## User corrections

- The third opening Town Hall must not wait for natural Wood and Stone income.
  As soon as the Market is complete, sell all starting Coal and almost all
  starting Iron, preserving only the calculated Iron needed for imminent
  building dependencies, and buy the missing Wood and Stone.
- Coal is primarily firearm ammunition and late-upgrade capital. It can be
  liquidated in the opening and restored from Mines or later trades before it
  becomes tactically necessary, usually near the end of peace time.

## Agent mistakes

### Third Town Hall was not pre-funded

- Observed state: completed Market and second Town Hall, but the next Town Hall
  cost 6300 Wood and 6300 Stone while the stockpile was far below both.
- Wrong decision: queue the build and wait for retries/natural income.
- Consequence: the third Town Hall completed around game minute 7 instead of by
  2:00; the Russian AI obtained a decisive production lead.
- Recovery: mandatory liquidation of all Coal and nearly all Iron funded the
  building, but the timing loss was unrecoverable in a no-peace match.
- Prevention: the standard opening now specifies an unconditional Market
  conversion for the third Town Hall.

### Too much time was spent diagnosing infrastructure during a live no-peace match

- Observed state: no peace time, no military buildings, and the enemy object
  count grew from 46 to 212 while the agent was repairing the MCP session.
- Wrong decision: continue the economic/infrastructure diagnostic in the live
  match rather than prioritize immediate military survival or restart once the
  opening became irrecoverably late.
- Consequence: the base was destroyed before any combat force was produced.
- Prevention: expose and check peace settings before the opening; use a safe
  test configuration for controller diagnostics; in no-peace play, declare an
  unrecoverable opening and switch to defense instead of continuing a scripted
  economic benchmark.

### Stale/incomplete unit observations were reused

- Observed state: `session_state` reported 65 Peasants, while successive
  `observe_units(scope=own)` calls returned totals of 26 and then 2.
- Wrong decision: reuse handles captured several minutes earlier in an
  `assist_construction` command.
- Consequence: only 6 of 25 requested Mine builders were accepted; the follow-up
  assist call faulted in DWS.
- Prevention: reject action batches when the unit snapshot is inconsistent with
  macro counts; validate every handle immediately before dereferencing; never
  reuse a stale worker list after an observation inconsistency.

## Engine and MCP behavior

- `available_upgrades` can wedge the external MCP response path while formatting
  localized live data. Static upgrade metadata should come from the canonical
  `C:\projects\other\cossacks\derived\tech_tree.json`; the live command should
  be limited to dynamic access/queue state and made serialization-safe.
- Background progress is not implemented reliably. A reported active cadencer
  did not advance game time without real foreground.
- `observe_units` produced snapshots inconsistent with `session_state` during
  active simulation. Consumers need snapshot integrity metadata and must fail
  closed.
- `assist_construction` raised a trapped DWS access violation (`0xc0000005`)
  when supplied a stale mixed worker set around match termination. The DWS must
  validate the target and workers without unsafe dereferences and avoid scanning
  mutable player objects through unguarded `orders[0]` access.

## Economy and production

- Three Town Halls eventually completed and all ran infinite Peasant production.
- `eurmil.1` (+140% Food gathering) completed.
- Worker policy stabilized at 20 Food workers and the remainder on Wood, but no
  Mine had completed and no Blacksmith/Academy economy upgrade completed before
  defeat.
- Final pre-defeat strategic stockpile after the opening trade included 500
  Iron and 0 Coal by design; no ranged army existed yet, so ammunition was not
  the immediate cause of defeat.

## Combat

No army was produced. The match had no peace time, and Russia reached 212
objects against the player's collapsing state. No meaningful engagement or
defensive transition occurred.

## Result and evidence

Final `session_state` at game time 488.307:

- `match_result=lost`, `victory_state=2`;
- player objects: 14, enemy objects: 212;
- reported own state: 12 Peasants, 2 buildings, population used 0;
- visible enemy state: 191 units and 21 buildings;
- one Coal Mine existed with 0/5 workers.

## Requirements for the next revision

1. Make the third-Town-Hall Market conversion an executable opening phase with
   prospective scaled-cost calculation and explicit reserves.
2. Load static nation/building/unit/upgrade knowledge from the canonical
   machine-readable dataset in the main `cossacks` project.
3. Add snapshot consistency checks and freshness tokens to worker-handle actions.
4. Harden `assist_construction` against stale handles, target completion,
   destruction/capture, and match termination; add a regression test for the
   trapped access violation.
5. Remove or mark unsupported the current background-progress implementation.
6. Make peace time and opening recovery state first-class macro inputs before
   choosing economy versus defense.
