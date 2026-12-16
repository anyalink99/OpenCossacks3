# Delphi RTTI Field Relocations from November 26, 2026

The November 26, 2026 RTTI relocation batch added 7,196 bytes of relocation table entries for pointers inside Delphi type and property descriptors. Established: 3,972,011 / 5,768,048 bytes (68.862308358%).

| Data description | Established bytes |
| --- | ---: |
| [declared-rtti-relocations-20261126](../declared-rtti-relocations-20261126/README.md) | 7,196 |

For full verification, run the following route from a configured recovery environment with a local authenticated cache and an active publication window:

```powershell
python decomp/experiments/niotid-rtti-linker-20261126/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route verifies historical inputs and interval ownership, reproduces the new sources and data, then builds the entire EXE and compares it against the reference binary. The ledger and coverage map retain the shared denominator of 5,768,048 bytes. Editing and in-game verification workflows are documented in the individual module READMEs.
