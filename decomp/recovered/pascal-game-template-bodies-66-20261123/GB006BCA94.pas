unit GB006BCA94;
interface
type
TW006BCA94_0 = class;
TW006BCA94_1 = class;
TW006BCA94_2 = class;
TW006BCA94_3 = class;
TW006BCA94_4 = class;
TW006BCA94_5 = class;
TW006BCA94_6 = class;
TW006BCA94_7 = class;
TW006BCA94_8 = class;
TW006BCA94_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW006BCA94_1;
end;
TW006BCA94_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(P0: Integer): TW006BCA94_3;
end;
TW006BCA94_2 = class(TObject)
  Pad0: array[0..64] of Byte;
  F45: Byte;
end;
TW006BCA94_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW006BCA94_4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW006BCA94_5;
end;
TW006BCA94_5 = class(TObject)
  function dep_00514D0C(P0: Integer): TW006BCA94_2;
end;
TW006BCA94_6 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW006BCA94_4;
end;
TW006BCA94_7 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BCA94_8;
end;
TW006BCA94_8 = class(TObject)
  function dep_007102A4: TW006BCA94_6;
end;
TV006BCA94 = class(TObject) function sub_006BCA94(A: Integer; B: Integer; S0: TW006BCA94_0): Boolean; end;
function dep_00705944: TW006BCA94_7;
implementation
function TW006BCA94_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW006BCA94_1.dep_00834E0C(P0: Integer): TW006BCA94_3;
begin Result := nil; end;
function TW006BCA94_5.dep_00514D0C(P0: Integer): TW006BCA94_2;
begin Result := nil; end;
function TW006BCA94_8.dep_007102A4: TW006BCA94_6;
begin Result := nil; end;
function dep_00705944: TW006BCA94_7;
begin Result := nil; end;
function TV006BCA94.sub_006BCA94(A: Integer; B: Integer; S0: TW006BCA94_0): Boolean;
var I1: Integer; T0: TW006BCA94_2;
begin
  if S0 <> nil then begin
for I1 := (S0.F8.dep_00425DDC - 1) downto 0 do begin
T0 := dep_00705944.F4C.dep_007102A4.F10.F30.dep_00514D0C(S0.F8.dep_00834E0C(I1).F10);
if T0 <> nil then begin
T0.F45 := 1;
end;
end;
Result := True;
end else begin
Result := False;
end;
end;
end.
