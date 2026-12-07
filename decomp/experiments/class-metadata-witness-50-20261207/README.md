# Class metadata from compiled class witnesses, fiftieth route (CLS17: DelphiScript / state machine / behaviours)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md), the
latest witness route of this chain installed in main, and a sibling of META16's forty-eighth route (same base,
disjoint classes; split recorded in `.local/wave13/META16/claims.md`). Chunk prefix `class_metadata_witness_50a/`,
measurement variables `CW50_*`. Generators (`.local/wave13/CLS17/tools/mk50.sh`): `mkw50.py` (copy, renames, the
filler kind of CORE14's thirty-sixth route via `rule50_filler*.py.txt`, `tests50.py.txt`), `mklayers50.py`,
`mkdecl50a.py` .. `mkdecl50c.py` (helpers `lib50.py`); pins `pins50.py`.

## Accepted layers (L1, Q-META17-2; same rule as the twenty-third route)

The route lists five more game template-bodies layers whose real units declare complete class layouts:
`pascal-game-template-bodies-XDMScriptTypes-20261207` (dsBase TDSTypeBase / TDSLabel / TDSFunction /
TDSTypeCompileBase, dsUnit TDSUnit, dsManager TDSManager, XDMScript TXDMScript), `...-XDMScript-20261204`
(dsTypeArray TDSTypeArray), `...-dsCompiler-20261202` (TDSCompileProgInfo, TDSCompilerFuncCall, TDSVarsList),
`...-XPlayer-20261205` (TXProgressSection, TXProgressPartition), `...-x64_InstrStream-20261206` (TX64_InstrStream).
Member-less type stubs of these layers are not witnesses (tenth route).

## Declarations (own fields typed from installed code; descriptive names unless stated)

* batch a: XBehaviours TXRollBehaviour, TXMiniMapPrimitiveBehaviour, TXProgressStateMachineBehaviour,
  TXCondBehavList; dsCommon TDSPasTokenizer (three TDSPasToken buffers, B2 TDSToken); XStateMachine
  TXStateMachineArgs.
* batch b: XBehaviours TXCondBehavNode (six Byte selectors: enumeration indexes whose types are not evidenced),
  TXConditionMachineBehaviour (FStateMachine / FStateIndex / FInterval named after the literals of its SetProperty
  method 0x618238); amendment TXCondBehavList.FOwner -> TXConditionMachineBehaviour (forward declaration).
* batch c: dsCompiler TDSCompiler (FLinker B2 TX64_Linker; +1C / +20 / +28 from the dsCompiler unit routines).

## Naturalness-audit list

* Filler (owner decision 2026-12-07 (a)): none in this route.
* Untyped `Pointer` fields (precedent TXCollisionMeshProperty): TXStateMachineArgs FFirst / FLast,
  TXCondBehavNode FData1 / FData2, TDSCompiler FResult.
* Descriptive names: all own fields except TXConditionMachineBehaviour's three literal-named fields.

SELECTION

## Not taken (scope of CLS17, see `.local/wave13/CLS17/status.md`)

Classes with own-span dwords that no own method touches while the filler gate is blocked by `[reg+disp]` hits in
the (large) unit routine sets, or whose fields have no evidenced type: TXRayCastBehaviour, TXBaseState / TXDWSState
/ TXStateMachine, TXPlayer, TXPlayers, TXArmy, TXArmies, TXProgressPlayers, TScriptThread, TXSerialPostInfo,
TXSerialProcInfo, TDSVariable, TDSProgram; classes without native unit evidence (TDSPasToken, TDSTypeClass,
TDSTypeString, TDSVariableInfo, TDSWatcher, TX64_Mnemonic, TX64_Token); TDSProgramBlock (its only layout is in the
numbered layer GB0051CF08, a fork for the witness).

## Commands

    C3_CLASS_WITNESS_STORAGE=C:\Temp\short python decomp/experiments/class-metadata-witness-50-20261207/discover.py --inventory INVENTORY_DIR [--check]
    python decomp/experiments/class-metadata-witness-50-20261207/tests.py
    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/class-metadata-witness-50-20261207/recovery-targets.json -- python decomp/experiments/class-metadata-witness-50-20261207/verify.py --install

Full EXE checkpoint, source-edit and runtime stages are pending.
