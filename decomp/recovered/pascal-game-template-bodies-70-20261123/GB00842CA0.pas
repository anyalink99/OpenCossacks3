unit GB00842CA0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TW00842CA0_0 = class(TObject)
  function dep_008977B8(var V: TVec3; const Name: AnsiString; N: Integer): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895F10(var I: Single; const Name: AnsiString): Boolean;
end;
TV00842CA0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TVec3;
  F18: Boolean;
  F19: Byte;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Single;
  F20: Boolean;
  F21: Boolean;
  function dep_0083959C(A: TW00842CA0_0): Boolean;
  function sub_00842CA0(A: TW00842CA0_0): Boolean;
end;
function dep_00847254(const S: AnsiString): Byte;
implementation
function dep_00847254(const S: AnsiString): Byte;
begin Result := 0; end;
function TW00842CA0_0.dep_008977B8(var V: TVec3; const Name: AnsiString; N: Integer): Boolean;
begin Result := False; end;
function TW00842CA0_0.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW00842CA0_0.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW00842CA0_0.dep_00895F10(var I: Single; const Name: AnsiString): Boolean;
begin Result := False; end;
function TV00842CA0.dep_0083959C(A: TW00842CA0_0): Boolean;
begin Result := False; end;
function TV00842CA0.sub_00842CA0(A: TW00842CA0_0): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_0083959C(A) then begin
    F19 := 0;
    A.dep_008977B8(FC, 'Offset', 3);
    A.dep_00895DFC(F18, 'AutoOffset');
    if A.dep_00895F6C(S, 'OffsetCollideOption') then
      F19 := dep_00847254(S);
    A.dep_00895DFC(F1B, 'AutoPlateauTerrain');
    A.dep_00895F10(F1C, 'AutoPlateauTerrainRadius');
    A.dep_00895DFC(F20, 'AutoNormalizeTerrain');
    A.dep_00895DFC(F21, 'AutoDirectToCenter');
    if not A.dep_00895DFC(F1A, 'AutoExt') then begin
      if F1B or F20 or F21 then F1A := True
      else F1A := False;
    end;
    Result := True;
  end;
end;
end.
