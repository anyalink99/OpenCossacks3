unit GC00705024_CL2;

{ steam_api entry points loaded at run time (procedure variables of the Steam import unit) }

interface

type
  { SteamParamStringArray_t }
  TSteamParamStringArray = record
    Strings: PPChar;
    NumStrings: Integer;
  end;
  PSteamParamStringArray = ^TSteamParamStringArray;

var
  dep_00904A3C: function: Integer; cdecl;
  dep_00904C5C: function(Value: Integer; SteamID: Int64): Int64; cdecl;
  dep_00904C60: procedure(Handle: Int64; Text: PChar); cdecl;
  dep_00904C64: procedure(Handle: Int64; Text: PChar); cdecl;
  dep_00904C68: procedure(Handle: Int64; Value: Integer); cdecl;
  dep_00904C70: procedure(Handle: Int64; Text: PChar); cdecl;
  dep_00904C74: procedure(Handle: Int64; Text: PChar); cdecl;
  dep_00904C6C: procedure(Handle: Int64; Tags: PSteamParamStringArray); cdecl;
  dep_00904C78: procedure(Handle: Int64; Text: PChar); cdecl;

implementation

end.
