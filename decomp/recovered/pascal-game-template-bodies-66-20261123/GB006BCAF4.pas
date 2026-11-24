unit GB006BCAF4;
interface
type
TW006BCAF4_0 = class;
TW006BCAF4_1 = class;
TW006BCAF4_2 = class;
TW006BCAF4_3 = class;
TW006BCAF4_4 = class;
TW006BCAF4_5 = class;
TW006BCAF4_6 = class;
TW006BCAF4_7 = class;
TW006BCAF4_8 = class;
TW006BCAF4_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW006BCAF4_1;
end;
TW006BCAF4_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(P0: Integer): TW006BCAF4_3;
end;
TW006BCAF4_2 = class(TObject)

end;
TW006BCAF4_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW006BCAF4_4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW006BCAF4_5;
end;
TW006BCAF4_5 = class(TObject)
  function dep_00514D0C(P0: Integer): Integer;
end;
TW006BCAF4_6 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW006BCAF4_4;
end;
TW006BCAF4_7 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BCAF4_8;
end;
TW006BCAF4_8 = class(TObject)
  function dep_007102A4: TW006BCAF4_6;
end;
TV006BCAF4 = class(TObject) function sub_006BCAF4(A: Integer; B: Integer; S0: TW006BCAF4_0): Boolean; end;
function dep_00705944: TW006BCAF4_7;
procedure dep_00514C80(P0: TObject; P1: Integer);
implementation
function TW006BCAF4_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW006BCAF4_1.dep_00834E0C(P0: Integer): TW006BCAF4_3;
begin Result := nil; end;
function TW006BCAF4_5.dep_00514D0C(P0: Integer): Integer;
begin Result := 0; end;
function TW006BCAF4_8.dep_007102A4: TW006BCAF4_6;
begin Result := nil; end;
function dep_00705944: TW006BCAF4_7;
begin Result := nil; end;
procedure dep_00514C80(P0: TObject; P1: Integer);
begin end;
function TV006BCAF4.sub_006BCAF4(A: Integer; B: Integer; S0: TW006BCAF4_0): Boolean;
var I1: Integer; T0: TW006BCAF4_2;
begin
  if S0 <> nil then begin
for I1 := (S0.F8.dep_00425DDC - 1) downto 0 do begin
T0 := TW006BCAF4_2(dep_00705944.F4C.dep_007102A4.F10.F30.dep_00514D0C(S0.F8.dep_00834E0C(I1).F10));
if T0 <> nil then begin
dep_00514C80(T0, 0);
end;
end;
Result := True;
end else begin
Result := False;
end;
end;
end.
