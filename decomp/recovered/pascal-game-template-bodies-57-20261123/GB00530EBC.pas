unit GB00530EBC;
interface
type
TW00530EBC_0 = class;
TW00530EBC_1 = class;
TW00530EBC_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00530EBC_1;
end;
TW00530EBC_1 = class(TObject)
  function dep_0051FC50(P0: Integer): Integer;
end;
TV00530EBC = class(TObject) function sub_00530EBC(A: Integer; B: TW00530EBC_0; S0: Integer): Boolean; end;
implementation
function TW00530EBC_1.dep_0051FC50(P0: Integer): Integer;
begin Result := 0; end;
function TV00530EBC.sub_00530EBC(A: Integer; B: TW00530EBC_0; S0: Integer): Boolean;
begin
  Result := (B.F18.dep_0051FC50(A) <> 0);
end;
end.
