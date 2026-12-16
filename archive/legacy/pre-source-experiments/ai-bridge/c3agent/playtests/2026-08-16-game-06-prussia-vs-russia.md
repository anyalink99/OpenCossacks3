# C3Agent playtest 06 - Prussia vs Russia

- Date: 2026-08-16
- Result: defeat by surrender (human-confirmed; engine result not awaited)
- Human player slot: 0
- Agent nation: Prussia
- Enemy players: Russia, normal AI
- Map/settings/fog: tiny random map, fog enabled, 15-minute peace time
- `c3agent.exe` commit/hash: `f034427` plus uncommitted protocol 19 work
- Controller protocol: 19

This file belongs only to this match. Do not add later-match events here.

## Technical prelude

The match was launched and controlled through native injection without mouse,
keyboard, or screenshots. Two default trace consoles showed outgoing MCP and
microcontroller commands and incoming observations. The game used the new
strict five-worker Mine policy and the explicit goal/prerequisite/resource
decision chain.

## Timeline and decisions

- The opening produced three Town Halls, all with infinite Peasant queues, but
  the third Town Hall was still far later than the required 2:00 target.
- The Mill +140% Food upgrade, Blacksmith +100% field/Food upgrade, and Academy
  +100% Wood upgrade (`pruaca.8`) completed.
- The base added Storehouses, Market, Blacksmith, Academy, two Barracks, one
  Stable, and six Mines. Every Mine was filled to exactly 5/5 after the
  protocol-19 worker-policy correction.
- Both Barracks ran infinite Musketeer production and the Stable ran infinite
  Dragoon production. Before the first attack the economy reached about 223
  Peasants, 283 population used, 18 buildings, and 30/30 Mine workers.
- The first large Russian Pikeman wave arrived without a useful MCP warning.
  It killed many Peasants and captured buildings before the response began.
- A force of roughly 54 Musketeers and 3 Dragoons defeated the first wave and
  briefly recaptured ground, but subsequent waves arrived while the economy
  and production base were collapsing.
- Russia captured and burned Town Halls, the Academy, Market, and original
  Storehouse. Captured Gold, Iron, and Coal Mines disappeared because the AI
  blew them up rather than leaving them available for recapture.
- The army later recovered to more than 140 combat units and a replacement
  Market reached about 46% construction, but the player had only roughly
  30-40 Peasants and one Town Hall against an AI with more than 500 objects.
- The human declared the position strategically lost and surrendered. The
  engine victory state was not awaited, so the result is recorded from human
  confirmation.

## User corrections

- When the enemy AI captures player buildings it often burns ordinary
  buildings and deliberately blows up Mines. A disappearing captured object is
  not evidence that it became neutral or safe; immediately verify ownership,
  recapture if it still exists, otherwise rebuild.
- Use a high simulation speed during safe macro phases. Slow speed without a
  tactical reason wastes the peace-time development window; reduce speed only
  when combat requires closer control or telemetry becomes unreliable.

## Agent mistakes

### The attack warning missed the decisive first wave

- Observed state: `under_attack=false`, `enemy_army_approaching=false`, and at
  times `scan_complete=false` while a large visible Pikeman force entered the
  base and assets were already being captured.
- Wrong decision: trust the negative alert and continue economy work.
- Cause: threat synthesis inspected only the first 192 objects from mixed unit
  lists. With 200+ own Peasants, completed Town Halls could be absent from that
  page; enemy combat units could likewise be beyond the first page.
- Consequence: the response began after mass Peasant and building losses.
- Prevention: paginate the full observation and compact it into own buildings
  plus visible enemy combat units. Independently alert on sudden losses of
  Peasants, buildings, or Mines even when the engine alarm is silent.

### The opening and production investment were still too slow

- Observed state: abundant resources existed during peace time, but only two
  Barracks and one Stable were running when more production queues were
  affordable.
- Wrong decision: leave spendable stockpiles idle and diagnose tooling instead
  of buying tempo through additional Stables/Barracks and upgrades.
- Consequence: the first real army was too small for repeated Russian waves.
- Prevention: every macro cycle must name the next goal and immediately spend
  non-reserved resources on Mines, production, housing, upgrades, or the trade
  that unlocks the goal.

### Recovery focused on reconstruction after the position was already lost

- Observed state: most Town Halls and economy buildings were gone, Peasant
  count had collapsed, and Russia exceeded 500 objects.
- Wrong decision: spend live time rebuilding a Market while repeated attacks
  continued and no credible economic parity remained.
- Consequence: the match continued without a plausible win condition.
- Prevention: add a strategic-loss assessment comparing production capacity,
  worker count, army, and enemy object lead; transition to an all-in defense or
  concede instead of silently treating reconstruction as recovery.

## Engine and MCP behavior

- `available_upgrades` and `poll_events` could hang or truncate output when
  Russian-localized CP1251 strings were emitted as if they were UTF-8. This
  repeatedly broke the external command loop during live play.
- `background_progress` sometimes worked, then reported
  `cadencer_active=true` and accepted 5x while game time stayed frozen at about
  1760.63. `cadencer_active` alone is not proof of progress.
- The engine attack alarm was insufficient for the first wave. Synthetic
  approach detection also failed because its input was not fully paginated.
- A captured building may remain hostile briefly and then disappear because
  the AI burns it. Captured Mines may be explicitly blown up. The current
  object stream cannot always identify cause from a count delta alone, so the
  alert must say `capture_or_destruction` until handle-level observation
  resolves it.

## Economy and production

- Successful: all six Mines were strictly 5/5; three mandatory economy
  upgrades completed; three Town Halls and three military queues ran infinite
  production.
- Failed: the three-Town-Hall timing, full early Mine occupation, continuous
  spending, and expansion to several parallel Stables/Barracks remained too
  slow for a 15-minute peace benchmark.
- After the first attack, worker and drop-off losses destroyed income faster
  than the replacement plan restored it.

## Combat

The first counterattack killed approximately 70 Pikemen and temporarily
recovered territory. Musketeers and Dragoons were effective against the wave,
but reinforcements and siege capability were late. The agent did not destroy
the Russian economy or reach a stable defensive line before surrender.

## Result and evidence

Defeat by human-confirmed surrender. At the decision point the player retained
roughly 30-40 Peasants, one Town Hall, a rebuilding Market, and a substantial
but strategically insufficient field army; Russia had more than 500 objects
and continued sending waves. The game was closed before an authoritative
engine `match_result=lost` was collected.

## Requirements for the next revision

1. Paginate threat observations and test alerts with more than 192 own objects.
2. Add a persistent asset-loss/capture alert independent of the UI alarm.
3. Make all outgoing JSON valid UTF-8 for Russian-localized engine strings.
4. Report background simulation as stalled after two seconds without game-time
   progress; never infer progress from the cadencer flag alone.
5. Add handle-history classification for captured versus destroyed buildings.
6. Benchmark a deterministic three-Town-Hall-by-2:00 opening and automatic
   spending into all affordable Mine and military-production opportunities.
