# Publication of the 2026-11-24 day run

The checkpoint route of [checkpoint-speed-2-20261124](../checkpoint-speed-2-20261124/README.md), unchanged,
with this batch's reviewed inventory (`reviewed-inputs.json`). It publishes template rounds 39–59:
1,409 bodies, 103,243 bytes, of which 59,858 bytes lie outside the fixed index (named working-index
rows whose extent the exactly compiled body fixes).

| Rounds | Bodies | Bytes | What |
| --- | ---: | ---: | --- |
| 39 | 172 | 14,219 | typing by object path; named out-of-index entries (`pool_ext.py`) |
| 40 | 361 | 20,184 | destructors |
| 41–42 | 320 | 17,706 | unit finalization and initialization sections, class-method calls |
| 43–45 | 138 | 10,685 | arrays, declaration order, inlined locals, Result in the frame |
| 46–48 | 105 | 11,973 | handler tails of out-of-index routines, `with TX(Source) do`, try/except rows with literals |
| 49–55 | 167 | 14,448 | var string parameters, event handler calls, record copies, typed constants, loops |
| 56–57 | 66 | 6,437 | routine addresses, `setCC` comparisons, stack arguments of later calls |
| 58–59 | 80 | 7,591 | Byte functions, `var` parameters, `Length`, Single and Boolean fields written by plain moves |

Corrections to frozen round READMEs (left as their proofs pin them): round 52 installs 14 bodies,
3,137 bytes (11 entries of the fixed index), not the 18 bodies and 3,766 bytes its README and commit
message state; the first line of round 49's README begins with a stray `n`.

New checked rules live in the rounds' own `build.py`: TypeInfo(AnsiString) cells (round 41), literal,
cell and float binders in the exception path (round 48), typed constants in the code section (round
54). The lifter and its tools are described in [tools/d7_lifter](../../../tools/d7_lifter/README.md).

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication/runner.py --fast-build
    python decomp/experiments/run-20261124-publication/runner.py validate --claim UUID --cache .local/cache310 --workers 4

Source edits and runtime behavior of the recovered bodies are pending.

## Second publication of the day

On top of `origin/main` 976b1c2e (the second agent's published batch, merged locally with the
manifest taken from it and the template layers appended), this publishes template rounds 60–69:
169 bodies, 15,859 bytes.

| Rounds | Bodies | Bytes | What |
| --- | ---: | ---: | --- |
| 60–63 | 67 | 7,819 | plain routines, object results, fields passed by address, padding parameters, nested try/finally; round 60 adds the checked TRYCONT rule |
| 64–66 | 71 | 6,003 | set constants, `as`, framed constructors, Double and Int64 clears, byte results |
| 67–69 | 31 | 2,037 | `Result := X; Exit`, stack-kept locals, byte parameters in `ebx` |

`tools/d7_lifter/check_frozen.py` (run by `finalize.sh`) now refuses edited or CRLF pins of frozen
rounds; the coverage map and daily history are refreshed before validation.
