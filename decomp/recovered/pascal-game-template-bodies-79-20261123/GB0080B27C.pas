unit GB0080B27C;
interface
type
TM = class(TObject)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: AnsiString;
end;
TS = class(TObject)
  function dep_0080C260: Byte;
end;
TV0080B27C = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TM;
  Pad1: array[0..$138-$A4-1] of Byte;
  F138: TS;
  F13C: AnsiString;
  F140: AnsiString;
  F144: AnsiString;
  F148: AnsiString;
  function GetSeasonLibMaterialName: AnsiString;
end;
implementation
function TS.dep_0080C260: Byte; begin Result := 0; end;
function TV0080B27C.GetSeasonLibMaterialName: AnsiString;
begin
  Result := FA0.F3C;
  if F138 <> nil then
    if (F138.dep_0080C260 = 0) and (Length(F13C) > 0) then Result := F13C
    else if (F138.dep_0080C260 = 1) and (Length(F140) > 0) then Result := F140
    else if (F138.dep_0080C260 = 2) and (Length(F144) > 0) then Result := F144
    else if (F138.dep_0080C260 = 3) and (Length(F148) > 0) then Result := F148;
end;
end.
