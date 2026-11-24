unit GB007E73CC;
interface
type
TV007E73CC = class;
TW007E73CC_1 = class;
TW007E73CC_2 = class;
TW007E73CC_3 = class;
TW007E73CC_4 = class;
TW007E73CC_5 = class;
TV007E73CC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: TW007E73CC_4;
  function dep_007E6E84: Integer;
  procedure dep_007E6F88;
  procedure dep_007E7034(var P0; var P1; P2: Integer; P3: Integer; P4: TObject);
  procedure dep_007E70E4(P0: Integer; P1: Integer; P2: Integer; P3: Single);
  procedure sub_007E73CC(A: TW007E73CC_1; B: Integer; S0: Single);
end;
TW007E73CC_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  function dep_007E6E84: Integer;
  procedure dep_007E6F88;
end;
TW007E73CC_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
end;
TW007E73CC_3 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW007E73CC_2;
end;
TW007E73CC_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW007E73CC_5;
end;
TW007E73CC_5 = class(TObject)
  function dep_00710228: TW007E73CC_3;
end;
function dep_00592BBC(P0: TObject): Integer;
function dep_00592A6C(P0: TObject): Integer;
function dep_00592AA4(P0: TObject): Integer;
function dep_00592AE0(P0: TObject): Integer;
function dep_00592B18(P0: TObject): Integer;
implementation
function TV007E73CC.dep_007E6E84: Integer;
begin Result := 0; end;
procedure TV007E73CC.dep_007E6F88;
begin end;
procedure TV007E73CC.dep_007E7034(var P0; var P1; P2: Integer; P3: Integer; P4: TObject);
begin end;
procedure TV007E73CC.dep_007E70E4(P0: Integer; P1: Integer; P2: Integer; P3: Single);
begin end;
function TW007E73CC_1.dep_007E6E84: Integer;
begin Result := 0; end;
procedure TW007E73CC_1.dep_007E6F88;
begin end;
function TW007E73CC_5.dep_00710228: TW007E73CC_3;
begin Result := nil; end;
function dep_00592BBC(P0: TObject): Integer;
begin Result := 0; end;
function dep_00592A6C(P0: TObject): Integer;
begin Result := 0; end;
function dep_00592AA4(P0: TObject): Integer;
begin Result := 0; end;
function dep_00592AE0(P0: TObject): Integer;
begin Result := 0; end;
function dep_00592B18(P0: TObject): Integer;
begin Result := 0; end;
procedure TV007E73CC.sub_007E73CC(A: TW007E73CC_1; B: Integer; S0: Single);
var L0: TW007E73CC_2; L4: Integer; L8: Integer;
begin
  if F1C = nil then Exit;
  if A.dep_007E6E84 <= 0 then Exit;
  L0 := F1C.F1C.dep_00710228.FC4;
  if (S0 > 0.5) or (dep_007E6E84 = 0) then begin
if dep_00592BBC(L0) <> A.dep_007E6E84 then begin
A.dep_007E6F88;
end;
L0.FC := A.F8;
L0.F10 := A.FC;
L0.F14 := A.F10;
L0.F18 := A.F14;
L0.F1C := A.F18;
end else begin
if dep_00592BBC(L0) <> dep_007E6E84 then begin
dep_007E6F88;
end;
L0.FC := F8;
L0.F10 := FC;
L0.F14 := F10;
L0.F18 := F14;
L0.F1C := F18;
end;
  dep_007E7034(L4, L8, F8, A.F8, A);
  dep_007E70E4(dep_00592A6C(L0), L4, L8, S0);
  dep_007E7034(L4, L8, FC, A.FC, A);
  dep_007E70E4(dep_00592AA4(L0), L4, L8, S0);
  dep_007E7034(L4, L8, F10, A.F10, A);
  dep_007E70E4(dep_00592AE0(L0), L4, L8, S0);
  dep_007E7034(L4, L8, F14, A.F14, A);
  dep_007E70E4(dep_00592B18(L0), L4, L8, S0);
end;
end.
