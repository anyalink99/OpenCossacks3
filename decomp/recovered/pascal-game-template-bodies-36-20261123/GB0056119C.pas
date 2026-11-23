unit GB0056119C;
interface
type
TW0056119C_0 = class;
TW0056119C_1 = class;
TV0056119C = class;
TW0056119C_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0056119C_1;
end;
TW0056119C_1 = class(TObject)

end;
TV0056119C = class(TObject)
  procedure dep_00561200(P0: TObject; P1: TObject);
  procedure sub_0056119C(A: TW0056119C_0; B: Integer);
end;
implementation
function TW0056119C_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0056119C_0.dep_004C32FC(P0: Word; P1: Integer): TW0056119C_1;
begin Result := nil; end;
procedure TV0056119C.dep_00561200(P0: TObject; P1: TObject);
begin end;
procedure TV0056119C.sub_0056119C(A: TW0056119C_0; B: Integer);
var L4: TW0056119C_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00561200(A, L4);
finally
L4.Free;
end;
end;
end.
