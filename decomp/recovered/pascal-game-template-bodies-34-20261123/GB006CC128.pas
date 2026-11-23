unit GB006CC128;
interface
type
TV006CC128 = class;
TW006CC128_1 = class;
TV006CC128 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
  procedure sub_006CC128(A: TW006CC128_1; B: Byte);
end;
TW006CC128_1 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
procedure dep_004CC92C(P0: TObject; P1: Byte);
implementation
function TW006CC128_1.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004CC92C(P0: TObject; P1: Byte);
begin end;
procedure TV006CC128.sub_006CC128(A: TW006CC128_1; B: Byte);
var SelfP: TV006CC128;
begin
  SelfP := Self;
  if A.dep_0040BE30('ZWrite') then begin
SelfP.F10 := B;
end else begin
if A.dep_0040BE30('ZTest') then begin
SelfP.F12 := B;
end else begin
if A.dep_0040BE30('ColorBuffer') then begin
SelfP.F14 := B;
end else begin
if A.dep_0040BE30('NoColorBuffer') then begin
SelfP.F15 := B;
end else begin
if (not A.dep_0040BE30('RenderDeferred')) and (not A.dep_0040BE30('Deferred')) then Exit;
dep_004CC92C(SelfP, B);
end;
end;
end;
end;
end;
end.
