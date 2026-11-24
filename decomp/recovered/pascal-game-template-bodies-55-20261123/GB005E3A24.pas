unit GB005E3A24;
interface
type
TV005E3A24 = class;
TW005E3A24_1 = class;
TW005E3A24_2 = class;
TW005E3A24_4 = class;
TV005E3A24 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005E3A24_1;
  Pad1: array[0..19] of Byte;
  F64: TW005E3A24_4;
  function sub_005E3A24: Integer;
end;
TW005E3A24_1 = class(TObject)
  function dep_005E2774: Integer;
end;
TW005E3A24_2 = class(TObject)

end;
TW005E3A24_4 = class(TObject)
  function dep_005E25BC: TW005E3A24_2;
end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
implementation
function TW005E3A24_1.dep_005E2774: Integer;
begin Result := 0; end;
function TW005E3A24_4.dep_005E25BC: TW005E3A24_2;
begin Result := nil; end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
begin end;
function TV005E3A24.sub_005E3A24: Integer;
var L0: Integer; L1: TW005E3A24_2;
begin
  L0 := F4C.dep_005E2774;
  L1 := TW005E3A24_2(Self);
  if L0 <> 0 then begin
L1 := F64.dep_005E25BC;
dep_005E1CE0(L1, L0);
Result := Integer(L1);
Exit;
end;
  Result := 0;
end;
end.
