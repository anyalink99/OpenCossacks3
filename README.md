<div align="center">

# OpenCossacks3

**Byte-exact source recovery of *Cossacks 3***

[![Base Recovery](https://img.shields.io/badge/cossacks.exe-100.000%25%20byte--exact-2ea043?style=flat-square)](docs/ACT1_ARCHIVE.md)
[![License](https://img.shields.io/badge/License-MIT-d29922?style=flat-square)](LICENSE)

</div>

---

**OpenCossacks3** recovers the source code of *Cossacks 3* from the original executable. Act 1 reached
**100.000000%** byte-exact ownership of the DRM-free Windows executable (`5,621,248 / 5,621,248` bytes across
`CODE`, `DATA`, `.idata`, `.edata`, `.rdata`, `.reloc` and `.rsrc`). Pascal, BASM and C sources together with
declarative data descriptions compile back to the original file bit for bit.

The next step is a portable engine written in Free Pascal and built only from this project's own Act 1 sources in
[`decomp/`](decomp/). An earlier engine tree in `src/` was based on third-party sources and has been removed; see
[`NOTICE.md`](NOTICE.md).

---

## Repository Layout

| Directory | Contents |
| --- | --- |
| [`decomp/`](decomp/) | Act 1 recovery: verified source layers, `data-layers`, reconstruction toolchain, Delphi 7 reference headers and EXE coverage map. |
| [`recovery/`](recovery/) | Cryptographic Act 1 reference anchor ([`anchor.json`](recovery/anchor.json)) and accepted-code ledger. |
| [`tools/`](tools/) | Recovery, verification and analysis tools. |
| [`docs/`](docs/) | Act 1 archive overview, recovery toolchain research and plans, validation and diagnostics guides. |
| [`archive/`](archive/) | Historical Act 1 records and pre-decompilation research. |

---

## Act 1 Verification

The proof has `1,607` recovery layers and `12` conflict-free `data-layers` covering `27,784` verified functions.
`source-inventory-v13` checks it in under a second, and `delta_exe_build` rebuilds the executable bit for bit.
Details: [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md), [`decomp/`](decomp/README.md),
[`archive/act1-history/PROGRESS.md`](archive/act1-history/PROGRESS.md).

<details>
<summary>View Act 1 Recovery Progress Chart</summary>

[![Daily source recovery progress history reaching 100.000%](docs/recovery-progress-history/progress.svg?v=2c5fc1120ce5)](docs/recovery-progress-history/README.md)

</details>

---

## Legal Notice

- **Source code and tooling only:** this repository contains recovered source code, tooling and verification
  metadata. It distributes no copyrighted *Cossacks 3* game assets (textures, models, audio, maps, campaigns,
  localization, `.pak` archives) and no retail binaries. Game files come from your own legally owned copy.
- **Trademarks:** *Cossacks 3* and related marks are trademarks of **GSC Game World**. OpenCossacks3 is an
  independent, non-commercial project and is not affiliated with, sponsored by or endorsed by GSC Game World.
- **Attribution:** the `decomp/` reconstruction toolchain comes from
  [pakompom/SpaceRangersHD_decomp](https://github.com/pakompom/SpaceRangersHD_decomp) (MIT). Repository history
  between commit `63f2cf567` and its removal contains an engine tree taken from
  [pakompom/Cossacks3_decomp](https://github.com/pakompom/Cossacks3_decomp). Details: [`NOTICE.md`](NOTICE.md).
- **License:** project-authored tooling and documentation are under the **MIT License**; see [`LICENSE`](LICENSE).
