# Native discovery index v2

After integrating the four local recovery batches, use the
[accepted-owner overlay](../native-index-integration-20261116/README.md) to regenerate
the current catalog. The counts and direct generator below describe the original
audited snapshot. The current catalog contains all 10,700 accepted owners and
4,941 remaining discovery candidates; no historical audit report was rewritten.

The active catalog also includes the [completion pass](../native-index-completion-20261116/README.md)
for the remaining 2,953 entries and `catalog --regions` evidence. The original
audit remains immutable; neither pass claims complete semantic identification.

27,382 unique VAs: 22,368 frozen roots, 71 additional accepted roots and 4,943
unresolved executable entry candidates. Full accepted intervals add 18,240 bytes
outside the frozen index across 638 owners. Default discovery shows the 4,943
candidates (first 50 rows); `--all` also includes established owners.

```powershell
python tools/recovery.py catalog --name IdSocket --limit 10
python tools/recovery.py catalog --status proposed_vmt_cfg_owner
python tools/recovery.py catalog --va 0x7A6430
```

Generated from the pinned frozen index, accepted ledger and published audit snapshots. Run `python decomp/experiments/native-index-expansion-20261116/generate.py` to regenerate and add `--check` to compare deterministically. `python tools/native_index.py --help` describes searches; `--all` includes established owners in the unfiltered results. The loader refuses changed input hashes.

Ranges are half-open. Frozen chunks and full accepted proof ranges remain separate in `range_evidence`; `ranges` is their per-root union. This does not resolve cross-root overlaps or aliases as independent ownership. Audit observations retain record IDs for accepted and unbounded entries; names are observations. Boundary statuses and candidate ranges are proposals, including 27 no-call proposals, 1,122 conditional proposals, 841 deferred entries, and remaining unbounded observations. They are not established ownership, source credit, proof inputs, or claim authority. Consult the pinned audit for full CFG and conflict evidence. This catalog does not alter historical proofs or the frozen native index.
