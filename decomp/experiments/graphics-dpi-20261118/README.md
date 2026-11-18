# Batch selection and Graphics.ScreenLogPixels

Run the following commands from the repository root in the recovery Python
environment. Sync refreshes the two remote refs used by the read-only selector.

```powershell
python tools/recovery.py sync
python decomp/experiments/graphics-dpi-20261118/select_batches.py --limit 5
```

Use `--storage 0x008FFD58` to inspect one address. An accepted or fully claimed
family gives an empty list. Each candidate carries a link into a pinned refusal
archive, an entry VA and a provisional size. The selector groups single-hit
image-memory refusals by storage VA. It excludes any candidate overlapping
either accepted ledger or an active VA claim and skips ambiguous observations.
An adjacent imported API call followed by a relocated absolute store of the
return register takes priority. Body count, total candidate bytes and storage
VA break ties. This heuristic currently recognizes direct calls through import
thunks followed by the x86 A3 instruction within an archived candidate.
Further dependencies, runtime aliases and claims made after sync require independent checks.

To inspect remaining dependencies of the ranked families before compiling and compare
the ranking with selection by bytes, use the [dependency preview and historical replay](../precompile-ranking-20261118/README.md).

## Forecast and outcome

Before the claim and compilation, Graphics ranked first among 47 eligible
storage groups. The prior Forms.HintHook group had already left the list.
The native call at 0x004391AD resolves to gdi32.GetDeviceCaps. Its return value
is stored at 0x008FFD58 by the instruction at 0x004391B2. The source assigns
that result to ScreenLogPixels with LOGPIXELSY (90). Both witnesses and the
fresh MAP were checked independently in the two images.
[Pre-claim forecast](forecast.json) · [Installed evidence](proof.json).

| Candidate | Native entry | Forecast bytes | Accepted bytes |
| --- | --- | ---: | ---: |
| Graphics.TFont.Create | 0x00431678 | 84 | 84 |
| Graphics.InitScreenLogPixels | 0x004391A0 | 53 | 53 |
| Graphics.InitDefFontData | 0x0043921C | 95 | 95 |
| Total | 3 bodies | 232 | 232 |

All three matched on the first fresh compile. The constructor uses the Delphi
conditional-construction ABI and initializes its resource, color and pixels
per inch. InitScreenLogPixels also creates the system palette. InitDefFontData
uses screen DPI for height and has a locale-specific charset/name branch.
The verifier reconstructs the 16-color array and short-string literal from
source, checks uniqueness and full contents, reuses frozen FontManager,
DefFontData and SysLocale evidence, and verifies the complete bodies, CFGs,
relocations, placement, native ownership and exact replay. The globals,
palette handle and literal storage remain native. The batch earns code credit
only for the three installed intervals.

`python decomp/experiments/graphics-dpi-20261118/test_selection.py` replays
the recorded selection using its Git refs, exercises a claim overlapping one
interior byte and checks that the new ledger alone removes Graphics even with
the pre-claim coordination snapshot. This experiment measures forecast error for
one family; comparative throughput and forecast accuracy across families are open.

For a compatible edit, copy the recovered project, change the relevant routine
in `pascal-vcl-142/Graphics.pas` preserving its ABI, layout and bound references,
and run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`.
An owned GUI fixture can exercise font construction and inspect PixelsPerInch,
the default font height and the locale-specific branch. Source-edit, runtime
behavior and the aggregate EXE checkpoint are pending for this batch.
