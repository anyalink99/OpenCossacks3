# Saved proof failure diagnostics

Step 3 adds a neutral JSON comparison and a compact text view of saved artifacts.
It never compiles, executes target code, invokes a verifier, changes a proof or
updates the ledger. The original saved verdict remains separate from every
diagnostic observation. Source credit is always zero.

```powershell
python tools/recovery.py diagnose --report decomp/experiments/script-diagnostics-20261116/deferred.json --va 0x51D010
python tools/recovery.py diagnose --report decomp/experiments/script-diagnostics-20261116/proof.json --va 0x52E3E4 --format json
```

The entry point uses the configured recovery environment and its existing pinned
Capstone dependency. All supplied paths are repository-relative. VA arguments are
hexadecimal. The report must contain exactly one matching record: duplicate records
are refused instead of selecting one silently.

## What the report explains

- Retains the saved symbol, status/error, record pointer and input hash. Known
  failure categories supply investigation guidance, not an inferred root cause.
- Displays raw bytes, instruction locations and decoded operands. Instruction
  shape aligns display rows only; constants, globals and registers are never
  normalized into a matching score or acceptance result.
- Shows the first displayed difference with nearby instructions, register reads/
  writes, stack-relative accesses, direct control targets and recorded bindings.
  This difference is not necessarily the verifier's first failed obligation.
- Preserves every supplied chunk and saved CFG/exception record. It decodes past
  returns. Undecodable tails remain visible; it does not guess a resynchronization.
  Saved instruction inventories keep inline unclassified bytes out of disassembly.
- Keeps all binding alternatives and module identities. Binding annotations are
  recorded evidence, not independently revalidated identities; no relocation is
  applied and no arbitrary immediate becomes an address.
- Reports raw region-size/byte differences separately, including data chunks.
  Ordinal chunk pairing is a display convention, not proof of correspondence.

Use JSON for all instructions, differences, chunks and full saved graphs. Text
shows the first difference and a summary. The tool is a diagnostic consumer, not
a replacement CFG builder, linker, ABI checker or proof cache.

## Accepted input forms and archive gaps

Legacy input may be a `deferred.json` array, a report with a `deferred` array,
the existing nested `deferred.deferred` form, or a report with `functions`.
Records containing `code`, `native`, their body hashes, addresses and saved graphs
can be displayed directly. Recorded `patches` remain visible as binding evidence.
The original reported native chunks are retained separately from the archived byte
region; the renderer does not invent ownership to reconcile them.

Many older failed records contain only `error`, `symbol` and `va`. These produce
an explicit partial report with missing artifacts and guidance. Some old `.asm`
dumps were bounded by a following symbol or a maximum dump size, rather than a
proved complete body. The tool does not silently promote such a dump to full CFG
evidence or associate a later rebuilt DLL/MAP with an earlier failed attempt.

An optional `--bundle .local/attempt-bundle.json` supplies additional archived
evidence. Schema 1 has these fields:

| Field | Contract |
| --- | --- |
| `schema` | Integer `1` |
| `report_sha256`, `record` | Exact report file hash and selected JSON pointer, such as `/deferred/0` |
| `association` | `recorded` only when the archive records the association; other values remain unverified |
| `sides.native`, `sides.compiled` | Entry VA, module `{name, sha256}`, `chunks`, and saved `cfg`; no inferred module identity |
| Each chunk | `{va, hex, sha256, kind}`; kind is `code`, `data` or `unclassified`; overlaps are refused |
| `artifacts` | Records `{role, path, sha256}`; roles include `native_image`, `compiled_image`, `map`; every listed artifact is hash checked |
| `bindings` | Saved offset/target/symbol/identity evidence, including unresolved alternatives; never normalized or executed |
| `compiler_context` | Recorded origins, effective settings, source/DCU resolution and remaining `conflicts`/`unresolved` facts |

The native module identity must agree with the original report when recorded.
Image artifact identities must agree with their corresponding module identities.
Hashes bind supplied bytes; they do not independently prove that a chunk belongs
to the stated module/extent, that the saved MAP bounds it, or that every dependency
was archived. Preserve that producer evidence when preparing a bundle. The tool
does not fabricate it from the current checkout.

`blocked` means a contradictory identity, corrupt hash, invalid shape or unavailable
listed artifact prevented interpretation; the CLI returns 2. `partial` means
available evidence was displayed but required context remains missing/uncertain.
`rendered` means the supplied records were rendered without those detected gaps;
it is never a completeness certificate or a successful proof. Partial rendering
returns 0 so it can be inspected; consumers must read the explicit status.

## Validation and bounded pilot

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python -m unittest discover -s tools -p test_proof_diagnostics.py -v
python tools/recovery.py run --claim CLAIM_UUID -- python tools/test_native_catalog_cli.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/failure-diagnostics-20261117/pilot.py --output .local/failure-diagnostics-pilot
```

Counterexamples include different large constants/globals, ambiguous bindings,
equal numeric addresses in different modules, branch targets after a return,
noncontiguous and exception-handler chunks, stack/register changes, inline data,
stale MAP/body hashes, missing compiler context and conflicting settings. They are
self-owned synthetic diagnostic fixtures, not new native proofs.

The real saved-case pilot includes two historical size failures and an accepted
relocation control. The failures must remain partial because the selected archive
does not contain their compiler bodies. The control must keep its accepted status
while showing its eight raw differences and eight corresponding saved binding
annotations. It also retains both saved control-flow records.

Three same-host render trials measure report processing only, with output writes
excluded. They do not measure time to diagnose a new failure or recovery throughput.
No historical native suites, fresh compilation, full EXE or game runtime is needed
to test this consumer. Strict checkers and the frozen Process123 triage stay unchanged.

Recorded validation: all 18 diagnostic tests and four catalog CLI tests passed.
The [saved-case result](pilot-result.json) records both partial failures and the
accepted control, with source/input hashes. Three render trials took 6.887, 4.915
and 3.635 milliseconds for those three cases together. These small saved inputs
do not establish performance on large bodies or an improvement in investigation time.

## Frontend decision and next step

Keep the JSON/text renderer for this increment. Objdiff adoption is deferred:
these old failures first need complete archived inputs, and no measured benefit
from a Delphi adapter has been established. No head-to-head objdiff benchmark was
performed and no claim of frontend superiority is made.

The module-wide type and binding inventory is step 4 and remains pending.
The [follow-up capture wrapper](../attempt-workflow-20261117/README.md) now preserves
declared producer inputs/outputs even after rejection. `diagnose --attempt MANIFEST`
consumes a fresh captured report when available. New producers can save available
body/CFG evidence through the failure hook. Historical producers and missing old
attempt artifacts remain unchanged; no silent rerun fills those gaps.
