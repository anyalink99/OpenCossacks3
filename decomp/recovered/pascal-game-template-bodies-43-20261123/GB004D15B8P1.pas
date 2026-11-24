unit GB004D15B8P1;
interface
type
TW004D15B8_0 = class;
TV004D15B8 = class;
TW004D15B8_0 = class(TObject)

end;
TV004D15B8 = class(TObject)
  function dep_004D14F4: TW004D15B8_0;
  function sub_004D15B8(A: Integer; B: Integer): Integer;
end;
function dep_004C25FC(P0: TObject; P1: Integer): Integer;
implementation
function TV004D15B8.dep_004D14F4: TW004D15B8_0;
begin Result := nil; end;
function dep_004C25FC(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function TV004D15B8.sub_004D15B8(A: Integer; B: Integer): Integer;
var L4: Integer; L8: TW004D15B8_0;
begin
  L8 := dep_004D14F4;
  try
L4 := dep_004C25FC(L8, 0);
finally
L8.Free;
end;
  Result := L4;
end;
end.
