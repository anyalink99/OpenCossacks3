# Diagnostic integration: prior RTL build repair

The first aggregate build exposed a pre-existing local RTL integration defect:
`SysUtils.Format` is unique among CODE MAP entries, but a DATA public has the
same name. The ordinary mixed builder correctly rejects that ambiguous name.
Only this installed row now uses the builder's existing explicit compiled-VA
path. Its complete frozen CFG, ABI, relocation and replay proof is unchanged.

This versioned verifier freshly recompiles all 117 bodies in that affected RTL
carrier, requires exact equality with the original frozen report, independently
checks the CODE/DATA collision, and verifies the entire original installation
with that single manifest adjustment. No checker, Pascal source, or historical
frozen evidence is changed; no additional source credit is awarded.

Two transitive text identity maps were originally pinned with local CRLF bytes
but committed with LF bytes. The new inventory pins their committed bytes and
also requires that their exact CRLF form reproduce the old hashes. Only these
two named evidence maps admit the two explicit transport representations. All
other historical inputs must retain their original exact hashes.

Run `verify.py` through the recovery guard. This adapter replaces the original
RTL verifier assignment in the local ledger, preserves its report assignment,
and permits the strict canonical full-EXE build to validate the integrated tree.
It does not execute generated code or the game.
