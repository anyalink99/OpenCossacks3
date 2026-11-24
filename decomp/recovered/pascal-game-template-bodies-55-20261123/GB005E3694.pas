unit GB005E3694;
interface
type
TV005E3694 = class;
TW005E3694_1 = class;
TW005E3694_2 = class;
TW005E3694_4 = class;
TV005E3694 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005E3694_1;
  Pad1: array[0..3] of Byte;
  F54: TW005E3694_4;
  function sub_005E3694(A: Integer): Integer;
end;
TW005E3694_1 = class(TObject)
  function dep_005E2774(P0: Integer): Integer;
end;
TW005E3694_2 = class(TObject)

end;
TW005E3694_4 = class(TObject)
  function dep_005E27C4(P0: Integer): TW005E3694_2;
end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
implementation
function TW005E3694_1.dep_005E2774(P0: Integer): Integer;
begin Result := 0; end;
function TW005E3694_4.dep_005E27C4(P0: Integer): TW005E3694_2;
begin Result := nil; end;
procedure dep_005E1CE0(P0: TObject; P1: Integer);
begin end;
function TV005E3694.sub_005E3694(A: Integer): Integer;
var L0: Integer; L1: TW005E3694_2;
begin
  L0 := F4C.dep_005E2774(A);
  L1 := TW005E3694_2(Self);
  if L0 <> 0 then begin
L1 := F54.dep_005E27C4(A);
dep_005E1CE0(L1, L0);
Result := Integer(L1);
end else begin
Result := 0;
end;
end;
end.
