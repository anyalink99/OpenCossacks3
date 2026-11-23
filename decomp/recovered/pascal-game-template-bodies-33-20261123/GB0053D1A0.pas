unit GB0053D1A0;
interface
type
TW0053D1A0_0 = ^TW0053D1A0_0R;
TW0053D1A0_1 = ^TW0053D1A0_1R;
TV0053D1A0 = class;
TW0053D1A0_3 = class;
TW0053D1A0_4 = class;
TW0053D1A0_5 = class;
TW0053D1A0_0R = record
  F0: Integer;
end;
TW0053D1A0_1R = record
  F0: TV0053D1A0;
end;
TV0053D1A0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0053D1A0_3;
  procedure sub_0053D1A0(A: TW0053D1A0_5; B: TW0053D1A0_0; S0: TW0053D1A0_1);
end;
TW0053D1A0_3 = class(TObject)
  function dep_0053C20C: Integer;
  function dep_0053C1F8(P0: Integer): TW0053D1A0_4;
end;
TW0053D1A0_4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW0053D1A0_5 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TW0053D1A0_3.dep_0053C20C: Integer;
begin Result := 0; end;
function TW0053D1A0_3.dep_0053C1F8(P0: Integer): TW0053D1A0_4;
begin Result := nil; end;
function TW0053D1A0_5.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
procedure TV0053D1A0.sub_0053D1A0(A: TW0053D1A0_5; B: TW0053D1A0_0; S0: TW0053D1A0_1);
var L0: Integer; I1: Integer;
begin
  B.F0 := -1;
  S0.F0 := Self;
  L0 := F4C.dep_0053C20C;
  for I1 := 0 to (L0 - 1) do begin
if A.dep_0040BE30(F4C.dep_0053C1F8(I1).F8) then begin
B.F0 := I1;
S0.F0 := TV0053D1A0(F4C.dep_0053C1F8(I1).FC);
Break;
end;
end;
end;
end.
