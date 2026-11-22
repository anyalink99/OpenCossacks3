# Paired Delphi library unit counters

Three Delphi carriers produce the startup and shutdown counter bodies of TntButtons, TntStdActns, TntStdCtrls, TntActnList, TntWideStrings, SynEditSearch, SynEditTextBuffer, IdUDPServer and IdStack.

The [proof](proof.json) checks 18 bodies totaling 486 bytes. Each initializer and finalizer shares its unit's writable counter. The startup table and relocated references establish the native owner for both roles. Fresh MAP entries and contributions establish the compiled owner, including source hashes and the original unit declaration. The verifier checks complete CFGs, the Delphi exception-cleanup ABI and byte-exact replay. The two Indy initializer boundaries come from their verified native entries and complete CFGs.

Run `verify.py` under the active batch claim to regenerate the report. To change a unit counter, rebuild the pair, regenerate its proof, and [build the mixed executable](../../recovered/README.md). Exercise startup and shutdown in an owned process. Source-edit and runtime stages are pending.
