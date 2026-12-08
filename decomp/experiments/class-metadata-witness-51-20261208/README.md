# Class metadata from compiled class witnesses, fifty-first route (CLS18: DelphiScript engine, XPlayer progress)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md) and a
sibling of the fiftieth route (CLS17; same base, disjoint classes; split in `.local/wave13/META16/claims.md`). Chunk
prefix `class_metadata_witness_51a/`, measurement variables `CW51_*`. Generators in `.local/wave13/CLS18/tools`
(`mk51.sh`: `mkw51.py` copy + filler kind of the thirty-sixth route, `mklayers51.py`, `mkdecl51.py`; pins `pins51.py`).
Every gate, rule and test of the forty-third route is kept; no new rule.

## Accepted layers (L1, Q-META17-2)

The role-named source revisions v2 (wave 14 CLS18, coordinator decision 2026-12-08: placeholder-shaped names replaced by
descriptive role names, comment "identifier not evidenced; role from code"; no layout or byte change):
`pascal-game-template-bodies-XDMScript2-20261208` (dsBase TDSTypeBase / TDSLabel / TDSFunction / TDSTypeCompileBase,
dsUnit TDSUnit, dsManager TDSManager, dsTypeArray TDSTypeArray, XDMScript TXDMScript),
`pascal-game-template-bodies-dsCompiler2-20261208` (TDSCompileProgInfo, TDSCompilerFuncCall, TDSVarsList) and
`pascal-game-template-bodies-XPlayer2-20261208` (TXProgressSection, TXProgressPartition). The layer pins are resolved
from the manifest bundle index (`mklayers51.py`), since layer numbers depend on the install order.

## Declarations

Unit evidence entries only (twentieth route, PACKAGEINFO unit of the class name; no declared unit): TDSUnit (dsUnit),
TDSManager (dsManager), TDSTypeArray (dsTypeArray), with the layer's fields and their code items (re-checked). Their
IDR method prefixes are the unnamed segments `_Unit179` / `_Unit377` / `_Unit176`, which made the layer's declarations
forks before.

## Naturalness-audit list

Descriptive names of the v2 layers (see their READMEs); TXProgressPartition.FTag (Q-META15W-1, constructor-only).
No filler field.

## Commands

    C3_CLASS_WITNESS_STORAGE=C:\Temp\short python decomp/experiments/class-metadata-witness-51-20261208/discover.py --inventory INVENTORY_DIR [--check]
    python decomp/experiments/class-metadata-witness-51-20261208/tests.py
    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/class-metadata-witness-51-20261208/recovery-targets.json -- python decomp/experiments/class-metadata-witness-51-20261208/verify.py --install

Full EXE checkpoint, source-edit and runtime stages are pending.
