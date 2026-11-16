# Fast120: migration of coordination tools

This versioned route admits changes to the exact seven coordination tool/test
paths listed in `runner.py`. Every other historical input still passes the
unchanged fast119 comparison. Before the full EXE it runs the coordination,
preflight and transport tests in the validation worktree. It then executes the
new proof verifiers, the same canonical-cache95 whole-image check, current
ledger check and a second full input audit. A successful result records
`route=fast120` and the exact HEAD/base/nonce. No old proof or checker is edited.

`tools/recovery_fast_validate.py` selects this route only while those tool paths
differ from the accepted remote main. Once published, ordinary recovery uses
fast119 again. The early preflight and guarded publish remain mandatory.
