# C3Agent replay study 01 - Russia vs Russia

- Date: 2026-08-16
- Source: human-played replay observed through protocol 20 telemetry
- Scope: opening, economy, production growth, and the transition out of peace
- Match settings: Russia vs Russia, 15-minute peace time
- Result: not studied; observation stopped at 23:39 by agreement

This is a replay study, not an agent playtest. It records demonstrated behavior
that may inform the playbook without treating one nation's build as universal.

## Timeline

- **0:41:** the first Town Hall, Mill, and Storehouse were complete; the Market,
  second Town Hall, and first Gold Mine were already under construction.
- **1:09:** the first Town Hall had infinite Peasant production, the Mill +140%
  Food upgrade was complete, three Mines were present, and the Market converted
  the opening stockpile aggressively: all Gold and Coal and nearly all Iron were
  sold, leaving about 1,000 Iron and producing roughly 9,500 Wood.
- **1:36:** all three Town Halls were complete and producing Peasants infinitely.
  Four Gold Mines were under way and the Blacksmith had started. This demonstrates
  the required sub-two-minute three-Town-Hall opening.
- **2:39:** the economy had three Town Halls, five Mines (four Gold and one Iron),
  the Blacksmith, and four Russian Barracks (two complete and two building).
  Pikeman production had begun.
- **3:23:** all four Barracks were complete and running infinite Pikeman queues;
  the Academy was being built. The replay had about 50 Peasants and six Mines.
- **4:44-6:46:** army count grew from roughly 74 to 110 Pikemen while the economy
  grew from 68 to 98 Peasants. Forest Storehouses were completed before the main
  Wood workforce was assigned. Academy +100% Wood completed by 6:46.
- **8:27-10:22:** the base expanded to 11-12 Mines, 117-144 Peasants, and roughly
  227-326 Pikemen. All twelve Mines were filled 5/5. Large counts reported as
  ordinary buildings were actually mostly Palisade segments, not fields.
- **12:40:** the observed base contained three Town Halls, four Russian Barracks,
  three Stables, two Storehouses, Academy, Blacksmith, Market, Mill, twelve Mines
  (four of each ore), about 392 Pikemen, 43 Don Cossacks, 14 Houses, and roughly
  177 Palisade segments.
- **13:36-14:45:** the economy reached about 189 Peasants and 503 military units.
  Shortly before peace expired, the Market converted most of a 46,500 Wood and
  9,400 Gold stockpile into Food, Iron, and Coal. All twelve Mines had received
  the first capacity upgrade and were occupied 75/75.
- **15:46:** peace had ended. The player had about 217 Peasants and 623 military
  units at 840/925 population.
- **16:00-16:30:** production broadened to four Stables, a Diplomatic Center with
  infinite Rundaširs, an Artillery Depot with infinite cannon production, a
  finite Grenadier component, and formation support units. The Mine network grew
  to fourteen: six Gold, four Iron, and four Coal.
- **18:12:** the first observed attack alarm occurred near `(14, -104)`, initially
  around an enemy Palisade line rather than our base. Event id 1 represented a
  meaningful combat contact even though the persistent under-attack flag did not.
- **18:49-22:06:** economy and production continued during combat. Own totals grew
  from roughly 1,011 objects / 239 Peasants to 1,457 objects / 288 Peasants. The
  later visible enemy pages included large Strelets groups, cannon, Rundaširs,
  officers, and drummers. At 23:39 the replay was paused and study ended.

## Demonstrated strategic lessons

- The three opening Town Halls can and should finish before 2:00. The enabling
  action is a planned early Market liquidation, not waiting for passive income.
- The early Gold bias was extreme: four Gold Mines before broadening into Iron
  and Coal. By the late peace phase the network was balanced at four of each,
  then expanded to six Gold / four Iron / four Coal.
- Production capacity was bought very early and kept continuously occupied.
  For Russia specifically, four early Russian Barracks with infinite Pikemen
  supplied cheap mass while Town Halls expanded the economy in parallel.
- Drop-off infrastructure preceded the large Wood reassignment, avoiding the
  long carry path seen in failed agent games.
- Mine expansion preceded routine capacity upgrades. Once nearby deposits were
  occupied, the first upgrade was applied broadly and all new slots were filled.
- The large pre-war Market conversion was goal-directed: idle Wood and Gold were
  transformed into Food and firearm ammunition before the peace timer expired.
- Palisade segments must be categorized separately from economic buildings,
  Houses, and fields. A raw `owned_buildings` jump is otherwise strategically
  misleading.
- Combat contact and approach-to-base detection are separate signals. Event id 1
  must not be discarded merely because `under_attack_or_capture` is false, while
  `enemy_army_approaching=false` is inconclusive when `scan_complete=false`.

## Important caveats and divergences

- Four early Barracks and mass Pikemen are a **Russia-specific opening**, not a
  generic rule for nations whose Barracks costs, unlocks, and unit rosters differ.
- The mandatory Blacksmith +100% field/Food upgrade was still not observed by
  about 10:56 despite ample resources. The replay demonstrates a strong build,
  not perfection; C3Agent should retain the existing early-upgrade requirement.
- Full paginated observations are not atomic while the replay runs. Totals can
  change between pages, so exact full-world counts require a paused snapshot or
  telemetry support for a single simulation-generation identifier.

## Telemetry requirements exposed by this study

1. Split Palisade/wall segments, gates, fields, Houses, and functional buildings
   in macro summaries.
2. Treat combat-contact alarm id 1 as actionable context and expose its semantic
   distinction from direct asset attack/capture.
3. Make paginated scans declare whether all pages belong to the same simulation
   generation; otherwise label aggregate counts approximate.
4. Preserve nation-specific build profiles separately from universal economic
   rules, selected from actual cost/access/unit data.
