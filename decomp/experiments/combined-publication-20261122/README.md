# RegExpr, GLScene, and Delphi RTL/VCL

36 claims cover 10,544 bytes across 62 bodies and 2,879 bytes of data. The bundle merges eight local branches. Sources, MAPs, and proofs for each batch are saved under `decomp/recovered` and `decomp/experiments`. The RegExpr build uses proven `source_typed_fields` and `source_strings` fields. Delphi VCL and RTL use separate table blocks with proven offsets and widths. Two UTF-8 slots of `System` replace the corresponding stock DCU slots.

For full verification, run `runner.py validate --claim UUID --storage PATH --cache PATH --workers 4` inside an integrator clone. Keep storage and cache inside the clone. The checkpoint runs fresh verifiers from the ledger, verifies integrity of accepted inputs, checks the byte-exact EXE reference, and builds the coverage map. A separate `test_transition.py` check swaps template bytes and confirms the exact data gain while keeping Pascal bodies unchanged.

For edits, use the corresponding Pascal carrier with the listed units and MAP from the module proof, then build with `python decomp/decomp.py mixed build --project recovered --allow-changes`. When changing ABI, virtual slots, managed-data ownership, or Delphi startup tables, update the contract and the specific proof. Edit and in-game behavior checks for the combined batch are pending.
