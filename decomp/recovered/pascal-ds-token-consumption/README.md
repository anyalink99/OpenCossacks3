# ds token consumption and token creation

Four full installed Pascal bodies / **122 indexed code bytes**; zero data and
outside-index bytes. The `ds-token-consumption-20261117` layer extends the
previous [source/token-location increment](../pascal-script-diagnostics/README.md).

`MatchKind` compares the current kind and advances only on success. `MatchText`
does the same using Delphi 7 `SameText` on the current `AnsiString`. `ConsumeKind`
returns the previous current kind and advances. All use the already recovered
`DsLocations.TTokenizerView.Advance`; its virtual scanner remains native.
This is the compiler's consumption interface, not a recovered language scanner.

`CreateTokens` creates previous, current and lookahead tokens using the native
`TDSToken` class reference and Delphi's original `TObject.Create`. Source token
VMTs and metadata are not installed. This factory intentionally allocates native
tokens as the original tokenizer does; it is not permission for callers to
allocate borrowed views, replace VMTs or choose a different allocator. Existing
native tokenizer lifetime still owns and destroys the three tokens. The source
token view is 32 bytes and the tokenizer prefix 36 bytes; native metadata and
fresh compiled references verify those extents.

Removed code dependencies: the four installed methods. Already recovered
Advance, token clear and token copy are reused without additional source credit.
Remaining dependencies: generic/Pascal scanner, trivia scanner, keyword tables,
tokenizer construction/destruction and native metadata. `SkipTrivia` was tried
twice; equal code length still failed strict byte comparison. It is excluded.

[Proof and deferred evidence](../../experiments/ds-token-consumption-20261117/README.md)
include complete fresh Pascal/MAP/CFG/ABI/relocation/replay, interval ownership,
native class binding, five corruption refusals and a separate complete 35-byte
RTL identity check for `SameText`. The official RTL implements that dependency
in assembler, so its identity check earns zero source credit.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-token-consumption-20261117/verify.py
python tools/recovery.py ledger --check
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter if Python is absent from PATH. The last command
checks the final aggregate committed tree, not each small source increment;
it builds and compares the full EXE without publishing. For a future supported
change, edit token-matching policy in a separate experimental project, build
that full EXE, then compile owned scripts and check success/failure advancement
and token lifetime. The normal baseline build rejects changed bytes.
Source-edit, CPU fixtures and engine runtime for this layer are **pending**.
