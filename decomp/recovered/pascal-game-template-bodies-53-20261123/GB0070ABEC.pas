unit GB0070ABEC;
interface
type
TV0070ABEC = class;
TW0070ABEC_1 = class;
TW0070ABEC_2 = class;
TW0070ABEC_3 = class;
TV0070ABEC = class(TObject)
  function dep_005200F0: Integer;
  function dep_005200C8(P0: Integer): TW0070ABEC_1;
  procedure sub_0070ABEC(A: TW0070ABEC_3; B: TW0070ABEC_2);
end;
TW0070ABEC_1 = class(TObject)
  F4: Integer;
  Pad0: array[0..19] of Byte;
  F1C: Integer;
end;
TW0070ABEC_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
TW0070ABEC_3 = class(TObject)
  procedure dep_008971C4(P0: Integer; P1: Integer);
end;
implementation
function TV0070ABEC.dep_005200F0: Integer;
begin Result := 0; end;
function TV0070ABEC.dep_005200C8(P0: Integer): TW0070ABEC_1;
begin Result := nil; end;
function TW0070ABEC_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
procedure TW0070ABEC_3.dep_008971C4(P0: Integer; P1: Integer);
begin end;
procedure TV0070ABEC.sub_0070ABEC(A: TW0070ABEC_3; B: TW0070ABEC_2);
var L0: Integer; I1: Integer; L2: TW0070ABEC_1;
begin
  L0 := dep_005200F0;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_005200C8(I1);
if (B = nil) or (B.dep_0040BE30(L2.F4)) then begin
A.dep_008971C4(L2.F4, L2.F1C);
end;
end;
end;
end.
