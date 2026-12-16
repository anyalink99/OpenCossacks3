# Act 1 Coordination Ledger Summary

> **Historical Act 1 Archive:** During Act 1 (byte-exact recovery of `cossacks.exe`, `5,621,248 / 5,621,248` bytes), parallel contributors and AI agent swarms coordinated workstreams and publication windows through an atomic Git ref ledger (`claims.json`). That ledger is now permanently archived under the Git tag **`act1-coordination-ledger`**.

## How to Inspect the Full Frozen Ledger

The full `27.1 MB` machine-readable ledger (`claims.json`) is frozen on the orphan Git tag `act1-coordination-ledger` (kept out of `main`'s working tree to keep clones fast while remaining 100% browseable and verifiable):

```bash
# View the commit metadata
git show --stat act1-coordination-ledger

# Extract the full claims.json ledger locally
git show act1-coordination-ledger:claims.json > claims.json
```

On GitHub, open **Tags → `act1-coordination-ledger`** to browse `claims.json` directly in the repository UI.

## Ledger Overview

| Metric | Value |
| --- | --- |
| **Archived Git tag** | `act1-coordination-ledger` |
| **Ledger file** | `claims.json` (`27,085,878` bytes) |
| **Coordination window** | `2026-10-16` → `2026-12-15` (60 days) |
| **Total recorded claims** | `2,958` |
| **Completed claims** | `1,384` |
| **Released / handed-off claims** | `1,386` |
| **Open at 100.000% freeze** | `188` |

## Top Recorded Actors / Sessions

| Actor / Session | Claims Recorded |
| --- | --: |
| `FG` (+ `FG2`, `FG-coordinator`) | `2,088` |
| `Niotid` (+ `Niotid-RTL-VCL-1124`) | `518` |
| `Codex` (`Codex`, `codex`, `Codex local`, `codex-local`, `codex-main`) | `317` |
| Other specialist sessions (`boyarin`, `Recovery-Integrator`, `GPT-6.1 Sol`, etc.) | `35` |
| **Total** | **`2,958`** |

For the full Act 1 proof inventory and byte-exact verification instructions, see [`docs/ACT1_ARCHIVE.md`](../../docs/ACT1_ARCHIVE.md) and [`PROGRESS.md`](PROGRESS.md).
