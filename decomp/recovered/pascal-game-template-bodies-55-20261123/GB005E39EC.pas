unit GB005E39EC;
interface
type
TV005E39EC = class;
TW005E39EC_1 = class;
TW005E39EC_2 = class;
TW005E39EC_4 = class;
TV005E39EC = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005E39EC_1;
  Pad1: array[0..19] of Byte;
  F64: TW005E39EC_4;
  function sub_005E39EC(A: Integer): Integer;
end;
TW005E39EC_1 = class(TObject)
  function dep_005E2774(P0: Integer): Integer;
end;
TW005E39EC_2 = class(TObject)

end;
TW005E39EC_4 = class(TObject)
  function dep_005E27C4(P0: Integer): TW005E39EC_2;
end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
implementation
function TW005E39EC_1.dep_005E2774(P0: Integer): Integer;
begin Result := 0; end;
function TW005E39EC_4.dep_005E27C4(P0: Integer): TW005E39EC_2;
begin Result := nil; end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
begin end;
function TV005E39EC.sub_005E39EC(A: Integer): Integer;
var L0: Integer; L1: TW005E39EC_2;
begin
  L0 := F4C.dep_005E2774(A);
  L1 := TW005E39EC_2(Self);
  if L0 <> 0 then begin
L1 := F64.dep_005E27C4(A);
dep_005E1CE0(L1, L0);
Result := Integer(L1);
end else begin
Result := 0;
end;
end;
end.
