unit GB0089151C;
interface
procedure M(var Obj);
implementation
procedure M(var Obj);
var
  Temp: TObject;
begin
  Temp := TObject(Obj);
  Pointer(Obj) := nil;
  Temp.Free;
end;
end.
