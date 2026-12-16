# Inventory of Accepted Witnesses Before the First Probe

`prepare-bindings --accepted-witnesses REV` uses an exact local Git revision.
The inventory is read through a single `git cat-file --batch` process. Each
blob is parsed once per query. The index is built over pairs remaining after
standard preparation and uses accepted bodies on the same VCL142 profile.
Replay verifies the ledger entry, MAP, DLL and native bytes, and a full replay
of the witness body. A single replay confirms all its matching operands in the
query. Bodies of the family under test are excluded from its own witness list.

## Measurements and Controls

The same six families were taken from the
[previous run](../recovery-techniques-20261120/README.md).
Both routes used the same fresh DLL/MAP in each of the three pairs. Cold mode
includes loading the witness inventory. Warm mode keeps the parsed inventory in
memory. Both include fresh carrier compilation, artifact verification, search,
and body checks.

| Median of three pairs | Prior post-refusal search | Batch search before first probe |
| --- | ---: | ---: |
| Cold run | 12.641 s | 3.942 s |
| Warm run | 3.786 s | 3.456 s |
| Strict probes | 17 | 16 |
| Confirmed bytes | 2,905 | 2,905 |

The shared inventory of original proofs for control body `GetMetricSettings`
was read once before the series in 6.815 s. Charging it in full to each cold
route yields 19.455 and 10.757 s. All 16 proofs matched the saved ones. The new
cold query read and parsed 123 Git objects; the warm query had zero re-reads and
zero re-parses. Both pairs of `TScreen.Create` were confirmed by a single replay
of `TScreen.Destroy`. Tampering with either address, DLL, or MAP caused refusal.
Excluding the witness removed both pairs from output.
[Measurements](witness-measurements.json) · [Controls](witness-controls.json)

Local `HEAD` does not yet contain these accepted witnesses. The standard command
with `--accepted-witnesses HEAD` diagnoses this and preserves the original
constructor refusal. Explicitly specifying local archive `a8a21f9d` passes. The
new path is opt-in via parameter; by default acceptance uses the prior
preparation.

## Two Archived Delphi Refusals

For `0x005E9480` and `0x008BB030`, both sides from the old archive were
checked. Bytes of rejected candidates were confirmed by saved DLL/MAP; the
native side was verified against the recorded hash. In both cases the original
refusal relates to body size while stack cleanup matches. In the second case,
slot accesses differ. Measurement did not establish a different ABI or justified
compiler flag. No new variants were run for these two bodies.
[Refusal analysis](archived-refusals.json)

## Analogs by VA

`python tools/recovery_knowledge.py --archive-va VA --image-sha256 SHA256`
looks up a saved result by address and SHA256 of an archived DLL. For a unique
exact signature it shows its candidate. Without an unambiguous exact hint it
checks BSim records of the same DLL. With no observation it shows an empty
result. Separate DLL and MAP hashes are saved for both sides. CLI tests covered
an exact pair, BSim, and refusing a match at the same VA in a different image.
[Exact signature archive](exact-archive.json)

To repeat the measurement, pass a new directory under `.local` to
`compare_witnesses.py` from recovery Python. The `check_refusals.py` check uses
the saved `Pilot.dll` and `Pilot.map` from `workflow-audit-20261016`.
