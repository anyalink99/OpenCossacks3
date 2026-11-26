unit GB00775F00;
//M TX.GetAlignX
interface
type
T50 = class(TObject)
  function dep_004D1860: Integer;
end;
T5C = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
end;
T44 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  Pad1: array[0..$5C-$48-1] of Byte;
  F5C: T5C;
  Pad2: array[0..$A8-$60-1] of Byte;
  FA8: Single;
  Pad3: array[0..$20D-$AC-1] of Byte;
  F20D: Byte;
  function GetAlignX: Single;
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function T50.dep_004D1860: Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TX.GetAlignX: Single;
begin
  if F20D = 0 then
    Result := dep_004A6A5C(FA8) div 2 + F44.F1C
  else if F20D = 2 then
    Result := F5C.F50.dep_004D1860 div 2 + F44.F1C
  else if F20D = 1 then
    Result := F5C.F50.dep_004D1860 - dep_004A6A5C(FA8) div 2 + F44.F1C;
end;
end.
