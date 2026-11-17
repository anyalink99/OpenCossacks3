# SynEdit word wrap source increment

Four original SynEdit 2.0.6 methods are installed in the main mixed build:
`TSynWordWrapPlugin.Create`, `LinesInserted`, `Reset`, and
`TCustomSynEdit.SetWordWrap`. They total 619 unique indexed code bytes.
The exact inventory, source lines, MAP/CFG and link evidence are in
`../../experiments/synedit-wordwrap-more-20261117/proof.json`.

The first three `SynEditWordWrap` source methods retain a native-owned editor
and plugin. `SetWordWrap` controls the plugin and cursor visibility. The constructor
source in this carrier changes one historical error string to the exact native
string and disables carrier assertions so the compiler emits path-independent
code placement. Its probe imports the local unit explicitly. The other three
methods compile from the unchanged original carrier.
The 32-byte all-character set in `Reset` is typed source data and is verified
as an operand; it earns no separate code credit.

The installed methods remove 619 bytes of opaque implementation from the mixed
EXE. `WrapLines`, `ReWrapLine`, cursor visibility, original VMTs, editor storage,
VCL services and object lifetime remain native boundaries. Their names, source
call sites, class metadata and selected ABI operands are proved; their bodies
are not credited here. Replacing them needs separate ownership and behavior work.

Reproduce the selected proof and whole image under an owned coordination claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/synedit-wordwrap-more-20261117/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

For a source edit, copy the project into an owned `.local` experiment and use
`python decomp/decomp.py mixed build --project .local/my-synedit --allow-changes`.
The linker accepts only the selected fixed-slot method shapes and proved ABI.
No word-wrap source edit or natural editor/runtime scenario was run for this
increment; those stages remain pending.
