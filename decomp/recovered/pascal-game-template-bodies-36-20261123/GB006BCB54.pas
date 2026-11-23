unit GB006BCB54;
interface
type
TW006BCB54_0 = class;
TW006BCB54_1 = class;
TW006BCB54_2 = class;
TW006BCB54_3 = class;
TW006BCB54_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BCB54_1;
end;
TW006BCB54_1 = class(TObject)
  function dep_007102A4: Integer;
end;
TW006BCB54_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW006BCB54_3;
end;
TW006BCB54_3 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(P0: Integer; P1: Single): Integer;
end;
TV006BCB54 = class(TObject) procedure sub_006BCB54(A: Integer; B: Integer; S0: Single); end;
function dep_00705944: TW006BCB54_0;
function dep_008364A4(P0: Integer): Integer;
function dep_00836280(P0: Integer; P1: Integer): TW006BCB54_2;
procedure dep_00834BFC(P0: Integer);
implementation
function TW006BCB54_1.dep_007102A4: Integer;
begin Result := 0; end;
function TW006BCB54_3.dep_00425DDC: Integer;
begin Result := 0; end;
function TW006BCB54_3.dep_00834E0C(P0: Integer; P1: Single): Integer;
begin Result := 0; end;
function dep_00705944: TW006BCB54_0;
begin Result := nil; end;
function dep_008364A4(P0: Integer): Integer;
begin Result := 0; end;
function dep_00836280(P0: Integer; P1: Integer): TW006BCB54_2;
begin Result := nil; end;
procedure dep_00834BFC(P0: Integer);
begin end;
procedure TV006BCB54.sub_006BCB54(A: Integer; B: Integer; S0: Single);
var L0: Integer; I1: Integer; L2: TW006BCB54_2; L3: Integer; I4: Integer;
begin
  L0 := dep_008364A4(dep_00705944.F4C.dep_007102A4);
  for I1 := (L0 - 1) downto 0 do begin
L2 := dep_00836280(dep_00705944.F4C.dep_007102A4, I1);
L3 := L2.F8.dep_00425DDC;
for I4 := (L3 - 1) downto 0 do begin
dep_00834BFC(L2.F8.dep_00834E0C(I4, S0));
end;
end;
end;
end.
