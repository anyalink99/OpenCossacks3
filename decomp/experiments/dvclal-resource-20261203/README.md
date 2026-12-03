# DVCLAL licence resource from its data description

Owner decision DATA7 Q3, 2026-12-03 (relayed by the wave-12 coordinator): own the 16 bytes of the RT_RCDATA
resource `DVCLAL` (VA 0x00958300, file 0x549500, the last bytes of `.rsrc` that `resource-section-20261122` left to
the template) by a data description "edition + 16-byte key".

| Interval | Bytes | Source |
| --- | ---: | --- |
| 0x00958300..0x00958310 (`RT_RCDATA/DVCLAL/0`) | 16 | [DVCLAL.json](../../recovered/source-resource-dvclal/DVCLAL.json) -> `dvclal_resource_01/00958300.asm` |

## What the description says

DCC32 links a `DVCLAL` resource into every program; `SysUtils.GDAL`/`RPR`/`RCS` load it by name and classify it by
`AL1` (xor of the four LongWords) and `AL2` (ror-5/xor chain) against `AL1s`/`AL2s` (Delphi 7 `SysUtils.pas`,
L15705-15728): index 0 Standard, 1 Professional, 2 Enterprise. The game's key `A2 8C DF 98 7B 3C 3A 79 26 71 3F 09
0F 2A 25 17` gives AL1 = $FFFFEBF0, AL2 = $20F7AEB6 = index 1: the original build used a **Professional** edition
compiler. (The owner question called it Enterprise; that label was wrong and is corrected here; the rule is the
approved one.) The pinned DCC32 (7.0 and 7.1) emits its own key `26 3D 4F 38 ...` (AL1 = 0, Enterprise), so no
compile reproduces the game's resource (resource-section-20261122, "Почему остались 16 байт"); the description is
the source.

`dvclal.py` reads only the description and the pinned SysUtils.pas: the key must be an edition key and its edition
must be the described one. The placement is the native resource directory's single `RT_RCDATA/'DVCLAL'/0` data
entry (verify.py; native bytes only compared).

## Proof (verify.py)

Pins (dvclal.py, physical.py, DVCLAL.json, SysUtils.pas, NASM); description/edition check; resource directory
placement inside file-backed `.rsrc`; ownership (no chunk row, no installed body; with `--inventory` every byte is
`no_accepted_pascal` and no owner row overlaps); NASM assembles the generated text to the key; the inverted image
patched with it equals the native image; `--install` writes the chunk row and proof.json; the adapter
(physical.py) re-derives the row and owns the 16 bytes.

## Editing

Changing `key` (with a matching `edition`) changes the linked resource: build with `mixed build --allow-changes` in
an experimental copy. The resource's size and place are fixed by the resource directory (resource-section-20261122);
other sizes need a new placement. A source-edit build
and a runtime test are pending (not run).
