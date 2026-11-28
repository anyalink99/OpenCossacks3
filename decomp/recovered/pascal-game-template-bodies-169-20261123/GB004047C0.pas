unit GB004047C0;
interface
type
  TObject = class(System.TObject)
    class function ClassInfo: Pointer;
  end;
implementation
class function TObject.ClassInfo: Pointer;
begin
  while False and (@Result = nil) do ;
  Result := PPointer(Integer(Self) + vmtTypeInfo)^;
end;
end.
