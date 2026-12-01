# OSWZipFile (source revision of one template body)

`OSWZipFile.pas` is the game's copy of SciZipFile (IDR `_Unit84`, 0x4A07EC..0x4A1438). It declares SciZipFile's
header records and the complete `TZipFile` field layout (VMT 0x4A0760, size 0x28, parent TObject). It
implements one method whose body is accepted: `AddFile` (0x4A1174). SysUtils.Now and DateTimeToFileDate stay
native boundaries (`dep_<VA>`), as in round 228.

The two directory fields are the source of the unit's anonymous dynamic-array TypeInfo records `.2` and `.3`.

* **Eliminated dependency:** the template unit name `GB004A1174_P6` for this body.
* **Remaining:** the other routines of the unit live in their own template units:
  * 0x4A0A78 in round 152; its template declares extra types and gives `.4`/`.5`;
  * 0x4A0F60 SetUncompressed in round 313; its template declares the ZLib view class first;
  * the unaccepted routines.

  Moving them here is a later revision.
* **Tests:** behavior and source-edit tests are pending.
