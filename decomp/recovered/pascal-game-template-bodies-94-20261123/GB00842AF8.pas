unit GB00842AF8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  procedure dep_008977B8(var V: TVec3; const N: AnsiString; C: Integer);
  procedure dep_00895DFC(var V: Boolean; const N: AnsiString);
  procedure dep_00895F6C(var V: AnsiString; const N: AnsiString);
  procedure dep_00895F10(var V: Single; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec3;
  F18: Boolean;
  F19: Byte;
  F1A, F1B: Boolean;
  F1C: Single;
  F20, F21: Boolean;
  function dep_008394E8(R: TR): Boolean;
  function sub_00842AF8(R: TR): Boolean;
end;
function dep_00847234(B: Byte): AnsiString;
implementation
procedure TR.dep_008977B8(var V: TVec3; const N: AnsiString; C: Integer); begin end;
procedure TR.dep_00895DFC(var V: Boolean; const N: AnsiString); begin end;
procedure TR.dep_00895F6C(var V: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
function TX.dep_008394E8(R: TR): Boolean; begin Result := False; end;
function dep_00847234(B: Byte): AnsiString; begin end;
function TX.sub_00842AF8(R: TR): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_008394E8(R) then begin
    R.dep_008977B8(FC, 'Offset', 3);
    R.dep_00895DFC(F18, 'AutoOffset');
    S := dep_00847234(F19);
    R.dep_00895F6C(S, 'OffsetCollideOption');
    R.dep_00895DFC(F1A, 'AutoExt');
    R.dep_00895DFC(F1B, 'AutoPlateauTerrain');
    R.dep_00895F10(F1C, 'AutoPlateauTerrainRadius');
    R.dep_00895DFC(F20, 'AutoNormalizeTerrain');
    R.dep_00895DFC(F21, 'AutoDirectToCenter');
    Result := True;
  end;
end;
end.
