unit GB004044B8;
interface
type
  TObject = class(System.TObject)
    function ClassType: TClass;
  end;
implementation
function TObject.ClassType: TClass;
begin
  while False and (@Result = nil) do ;
  Pointer(Result) := PPointer(Self)^;
end;
end.
