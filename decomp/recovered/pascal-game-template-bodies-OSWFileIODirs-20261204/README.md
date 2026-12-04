# OSWApplicationFileIO file-IO manager constructor (source revision, no byte credit)

`OSWApplicationFileIO.pas` is the round-168 unit GB004C37DC unchanged except for the unit name, the class name
TOSWApplicationFileIO (both evidenced by the class RTTI) and the four strings, now AnsiString typed constants
ModsDirectory/ModsIniFile/DlcsDirectory/DlcsIniFile (identifiers not evidenced, owner decision Q-DATA9-1).
`GC004C37DC.pas` is round 168's companion unit unchanged (the separator Char 0x8FF8AB read through its {$G+} cell).
Eliminated dependency: the four `dep_<VA>` data stand-ins. Remaining: the constructors 0x89CD54/0x8933D8, the manager
globals 0x8F4D44/0x8F4D48 and the separator 0x8FF8AB as `dep_<VA>` boundaries (targets.json). Behavior and
source-edit tests: pending.
