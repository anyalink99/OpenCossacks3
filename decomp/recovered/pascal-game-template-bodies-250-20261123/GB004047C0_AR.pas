unit GB004047C0_AR;
interface
type
  TObject = class(System.TObject)
    class function ClassInfo: Pointer;
  end;
implementation
class function TObject.ClassInfo: Pointer;
begin
  Result := PPointer(Integer(Self) + vmtTypeInfo)^;
end;
end.
