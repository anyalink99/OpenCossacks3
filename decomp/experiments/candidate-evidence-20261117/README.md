# Candidate evidence packet

Step 2 of the toolchain implementation sequence. The opt-in catalog mode joins
saved evidence for a native VA or name. It performs no recovery, compilation,
Ghidra analysis, annotation update, network fetch or claim mutation.

```powershell
python tools/recovery.py catalog --evidence --va 0x54EFE4 --attempt-report decomp/experiments/3ds-import-49/proof.json
python tools/recovery.py catalog --evidence --name ButtonRefreshClick --limit 5
python tools/recovery.py catalog --evidence --va 0x401229
```

Use exactly one `--va` or `--name`. VA syntax follows the catalog: `0x` for hex,
otherwise decimal. Name search is case-insensitive substring matching and returns
all matching addresses up to the explicit limit; it never chooses an ambiguous
match silently. `matched`, `shown` and `ambiguous` describe the selection.
Ordinary catalog queries retain their previous behavior. `--remote` and `--main`
on the recovery entry point select the locally cached remote refs for this mode.

The [follow-up workflow](../attempt-workflow-20261117/README.md) makes compact text
the default evidence view. Use `--format json` for the full packet, or
`--save-evidence .local/NAME.json` to save this exact snapshot without overwriting
an existing file. `--attempt-archive MANIFEST` joins freshly captured failure
records after hash/native-identity checks. The underlying packet API is unchanged.

## What is joined

| Evidence | Interpretation and boundaries |
| --- | --- |
| Current v2 catalog | Reuses the existing complete pinned-input check; established ranges stay separate from proposed/conditional/deferred ranges |
| Local and last-fetched remote accepted ledgers | Show exact entry versus overlapping accepted intervals, ledger-recorded installed status and proof references separately; current manifest is not independently checked |
| Last-fetched coordination | Show active/publishing target overlaps, including conservative candidate-range overlaps; expose no actor or ownership token |
| Saved Delphi metadata | Retain every matching entrypoint name/unit, including inherited/shared alternatives and entries absent from the catalog |
| Saved IDR fingerprints and library matches | Include database/version identities and record pointers; signature or stock-DCU matches grant no source credit |
| Tracked Pascal sources | Search unit basenames in existing Delphi references and recovered sources, hash up to 20 candidates and report truncation; no native linkage or declaration equivalence inferred |
| Explicit saved attempts | Link deferred records, recorded source hashes/pins and original reason; do not revalidate or reinterpret old proofs |
| Explicit Process123 journals | Show the needed fact and unchanged/changed/unavailable evidence files; missing legacy target identity stays visible |
| Saved form events | For simple ASCII handler strings, follow the form class and ancestors to published methods, respecting derived-name shadowing |

Each file input carries its content hash. Remote records carry a commit identity;
metadata and attempt facts carry a JSON pointer or journal line. Addresses are
qualified by native image hash, module and VA kind. The packet does not guess file
offsets, a compiler identity, full ABI or effective source/DCU resolution.

The packet reads Delphi metadata directly instead of adopting the historical-index
join in `metadata_links.json` as current ownership evidence. Basename source search
is deliberately bounded; adaptation history, license assessment, new KB fields,
IDP import, string/global-xref views and a complete declaration index remain future
increments. No recursive scan of historical experiments is performed to guess
previous attempts: supply the relevant files explicitly.

```powershell
python tools/recovery.py catalog --evidence --va 0x54EFE4 --journal .local/deferred.jsonl
```

## Uncertainty and refusal behavior

A changed or missing pinned catalog input refuses the packet, just as it refuses
the normal catalog. Optional missing/invalid sources and wrong-target snapshots
are excluded and marked unavailable or mismatched. Missing remote state never
means that a candidate is unclaimed or unaccepted.

Remote refs are last-fetched observations. `observed_at` is the packet read time,
not the last network verification time. Run normal sync and shared claim before
scheduling work. A recorded claim does not authorize this tool to execute anything,
and an absent overlap does not establish complete native ownership.

Historical deferrals can coexist with newer acceptance. The next-fact list points
to existing accepted work first. Changed journal evidence does not automatically
justify a new probe. Attempt records with no identifiable native target are excluded.

Form bindings are candidate static wiring decoded from the existing `value_debug`
representation. Only the supported ASCII representation is interpreted; other
values and unresolved handler names are not mapped. This is not a typed DFM decoder,
a complete event graph or runtime evidence. `name_preview` preserves aliases and
applies nothing; current Ghidra annotations have not been inspected for conflicts.

## Focused validation and saved-case pilot

Run under a maintenance claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python -m unittest discover -s tools -p test_candidate_evidence.py -v
python tools/recovery.py run --claim CLAIM_UUID -- python tools/test_native_catalog_cli.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/candidate-evidence-20261117/pilot.py --output .local/candidate-report-pilot
```

Synthetic tests cover ambiguity, off-index metadata, proposed boundaries, accepted
but uninstalled code, interior overlaps, inherited/overridden handlers, changed
journal evidence, missing/foreign inputs, source candidates, read-only behavior,
path containment and CLI dispatch. These fixtures are tests, not native evidence.

The pilot queries six existing Cossacks cases and checks their expected distinctions:

| VA | Saved case |
| --- | --- |
| `0x54EFD8` | Accepted and installed related 3DS routine |
| `0x54EFE4` | Historical deferral now accepted and installed; avoid repeating old work |
| `0x41848C` | Accepted proof without installation in the main project |
| `0x401229` | Deferred outside-index candidate; no established owned ranges |
| `0x403490` | Shared metadata entry; preserve multiple unit hypotheses |
| `0x8C11E4` | Published form handler with candidate component/event wiring |

It saves full packets and a summary under `.local`, including source hashes and
input identities. Three sequential trials use identical load/query boundaries;
output serialization is excluded from every trial. They do not establish cold-cache
performance, analyst lookup savings, token savings or end-to-end recovery speed.
Compare decisions and inspection effort with the old workflow before claiming such
benefits. See the [measurement review](../recovery-measurement-20261117/BASELINE_REVIEW.md).

Recorded validation: 14 focused packet tests and all four catalog CLI tests passed.
The six real saved-case assertions passed in three sequential trials. The
[recorded result](pilot-result.json) pins tool/input identities and gives total
load-plus-query times of 1.119, 1.265 and 1.126 seconds (median 1.126 seconds) for
all six cases together. This is report-processing time, not measured recovery gain.

The original catalog regression expected 4,941 default candidates, while the unchanged
`dc97e6f6` implementation and current pinned index return 4,933. The fixture count
was refreshed after reproducing that baseline result; selection logic was unchanged.

## Next boundary

This implements the bounded evidence packet. Detailed instruction/CFG mismatch
explanation is step 3; module-wide type/binding inventory is step 4. No body proof,
accepted ledger, native index, frozen evidence or full-EXE checkpoint is changed.
