# TNT Unicode action links

Twenty implementations add 1,198 unique source bytes, including 318 outside
the historical index. The wide menu overrides compare and update captions
and hints. Seven pairs of control overrides share the two recovered
`TntActionLink_SetCaption` and `TntActionLink_SetHint` helpers.

The [proof](proof.json) verifies the compiled and native dispatch slots,
the menu caption's published `WideString` getters and setters, and the
seven native caller sites for each shared helper. Complete finally paths
prove wide-string cleanup. The methods reuse the accepted TNT action
state and wide-control setters. They retain the ANSI menu comparison and
wide menu caption accessors through verified native entry points.

The action link borrows the action and client. The helpers manage temporary
wide strings and preserve existing client ownership and notification
semantics. Native component lifetime, VMT and RTTI data, and the retained
caption boundaries remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/unicode-action-links-20261118/verify.py
```

The verifier freshly compiles the pinned [TNT carrier and units](../../recovered/pascal-fast-tnt-112).
Pascal, MAP, DLL, log and proof are retained in `.local/unicode-action-links`.
For an intentional edit, copy the source and carrier to an isolated
experiment, refresh the affected layer and proof, and run the full EXE
build in [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture should
cover Unicode captions, inherited ANSI state, and client-owned caption
overrides. Source-edit, fixture and engine runtime verification are pending.
