# Class metadata from compiled class witnesses, fiftieth route (CLS17: DelphiScript / state machine / behaviours)

Versioned follow-up of [class-metadata-witness-43-20261207](../class-metadata-witness-43-20261207/README.md), the
latest witness route of this chain installed in main, and a sibling of META16's forty-eighth route (same base,
disjoint classes; split recorded in `.local/wave13/META16/claims.md`). Chunk prefix `class_metadata_witness_50a/`,
measurement variables `CW50_*`. Generators (`.local/wave13/CLS17/tools/mk50.sh`): `mkw50.py` (copy, renames, the
filler kind of CORE14's thirty-sixth route via `rule50_filler*.py.txt`, `tests50.py.txt`), `mklayers50.py`,
`mkdecl50a.py` .. `mkdecl50c.py` (helpers `lib50.py`); pins `pins50.py`.

## Accepted layers (L1, Q-META17-2; same rule as the twenty-third route)

The route lists one more game template-bodies layer: `pascal-game-template-bodies-x64_InstrStream-20261206` (TX64_InstrStream: InstanceSize and its InitTable, 20 B). Measured and not listed: XDMScriptTypes / XDMScript (TDSTypeBase has the placeholder-shaped name FValue28, so the dsBase chain is not natural; TDSUnit / TDSManager are forks by their segment unit), dsCompiler-20261202 (F4 / F8 / FC names), XPlayer-20261205 (F1C). A source revision of those layers with role names would unblock them.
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
  TXCondBehavNode FFirstValue / FSecondValue, TDSCompiler FResult.
* Descriptive names: all own fields except TXConditionMachineBehaviour's three literal-named fields.

## Selection

56 bytes in 10 classes, measured on INTEG15's pack-3 inventory (main 844eef574, 5,617,948; `C:/Temp/integ15/inv-pack-3`),
branch rebased on main 6179a4113; discover --check and tests (166/166) passed:

| Class | Bytes | Rows |
| --- | --- | --- |
| dsCommon.TDSPasTokenizer | 4 | InstanceSize 0x5187C0 |
| x64_InstrStream.TX64_InstrStream (accepted layer) | 20 | InstanceSize 0x52D92C; InitTable entries 0x52D962..0x52D972 |
| dsCompiler.TDSCompiler | 4 | InstanceSize 0x52F1A4 |
| XBehaviours.TXMiniMapPrimitiveBehaviour | 4 | InstanceSize 0x611EDC |
| XBehaviours.TXCondBehavNode | 4 | InstanceSize 0x611FF8 |
| XBehaviours.TXCondBehavList | 4 | InstanceSize 0x612070 |
| XBehaviours.TXConditionMachineBehaviour | 4 | InstanceSize 0x6120CC |
| XBehaviours.TXProgressStateMachineBehaviour | 4 | InstanceSize 0x6121E8 |
| XBehaviours.TXRollBehaviour | 4 | InstanceSize 0x61320C |
| XStateMachine.TXStateMachineArgs | 4 | InstanceSize 0x862420 |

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
