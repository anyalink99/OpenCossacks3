unit GB007E6EAC;
interface
type
TV007E6EAC = class;
TW007E6EAC_1 = class;
TW007E6EAC_2 = class;
TW007E6EAC_3 = class;
TW007E6EAC_4 = class;
TV007E6EAC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: TW007E6EAC_3;
  procedure dep_007E6E8C;
  function dep_007E6E58: Integer;
  procedure sub_007E6EAC;
end;
TW007E6EAC_1 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW007E6EAC_2;
end;
TW007E6EAC_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  function dep_00592BBC: Integer;
  function dep_00592B50(P0: Integer): Integer;
end;
TW007E6EAC_3 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007E6EAC_4;
end;
TW007E6EAC_4 = class(TObject)
  function dep_00710228: TW007E6EAC_1;
end;
procedure dep_007E6B8C(P0: Integer; P1: Integer);
implementation
procedure TV007E6EAC.dep_007E6E8C;
begin end;
function TV007E6EAC.dep_007E6E58: Integer;
begin Result := 0; end;
function TW007E6EAC_2.dep_00592BBC: Integer;
begin Result := 0; end;
function TW007E6EAC_2.dep_00592B50(P0: Integer): Integer;
begin Result := 0; end;
function TW007E6EAC_4.dep_00710228: TW007E6EAC_1;
begin Result := nil; end;
procedure dep_007E6B8C(P0: Integer; P1: Integer);
begin end;
procedure TV007E6EAC.sub_007E6EAC;
var L0: Integer; I1: Integer; L2: Integer;
begin
  if F1C = nil then Exit;
  dep_007E6E8C;
  L0 := F1C.F1C.dep_00710228.FC4.dep_00592BBC;
  for I1 := 0 to (L0 - 1) do begin
L2 := F1C.F1C.dep_00710228.FC4.dep_00592B50(I1);
dep_007E6B8C(dep_007E6E58, L2);
end;
  F8 := F1C.F1C.dep_00710228.FC4.FC;
  FC := F1C.F1C.dep_00710228.FC4.F10;
  F10 := F1C.F1C.dep_00710228.FC4.F14;
  F14 := F1C.F1C.dep_00710228.FC4.F18;
  F18 := F1C.F1C.dep_00710228.FC4.F1C;
end;
end.
