unit GB004044B8_AR;
interface
type
  TObject = class(System.TObject)
    function ClassType: TClass;
  end;
implementation
function TObject.ClassType: TClass;
begin
  Pointer(Result) := PPointer(Self)^;
end;
end.
