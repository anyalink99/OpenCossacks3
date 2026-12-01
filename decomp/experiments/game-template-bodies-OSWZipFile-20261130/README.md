# Source revision: TZipFile.AddFile in its real unit OSWZipFile (game-template-bodies-OSWZipFile-20261130)

Source revision v1 of one accepted body. No byte credit: the body, its interval and its proof stay the same;
only the source that produces it changes.

| VA | Size | Accepted row (retired) | Symbol in the revision |
| --- | ---: | --- | --- |
| 0x4A1174 | 443 | game-template-bodies-228-20261123 `GB004A1174_P6.TZipFile.AddFile` | `OSWZipFile.TZipFile.AddFile` |

## Why

AddFile passes the TypeInfo of both directories to `@DynArraySetLength`. These records are compiler output of
the unit that declares the fields:

* `.2` at 0x4A06CC: array of TLocalFile, elSize 42;
* `.3` at 0x4A06F0: array of TFileHeader, elSize 58.

Both have DynUnitName `OSWZipFile`. The template unit `GB004A1174_P6` already gives the native ordinals, but
under its own unit name. The revision:

* uses the real unit name OSWZipFile (IDR `_Unit84`; the game's copy of SciZipFile);
* keeps SciZipFile's records, as the template wrote them;
* completes TZipFile's real layout: VMT 0x4A0760, instance size 0x28, parent TObject, no class TypeInfo, no
  virtual overrides. `EndOfCentralDirectory: TEndOfCentralDir` sits at 0x0C (22 bytes) and
  `ZipFileComment: string` at 0x24, as in SciZipFile.

A fresh compile gives `.2`/`.3` OSWZipFile, and AddFile is byte-identical to round 228's compile with
relocated operands masked. anonymous-dynarray-typeinfo-2-20261130 witnesses the two records.

## Builder and proof

* `build.py` is round 228's builder. Only the module, unit, entry and archive names are changed. The row was
  proved there with the `d7-basm-bounds-v1` bounds.
* `verify.py` is the source-revision verify, with COUNT/BYTES 1/443.
* Round 228 keeps 15 rows.

Not done: behavior and source-edit tests (pending).
