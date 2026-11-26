unit GB00585AC0;
//va=585AC0
//size=49
//sym=TX.Destroy
//keep=@TX.Destroy
interface
type

TX = class(TObject)
  function dep_00587600(I: Integer): TObject;
  destructor Destroy; override;
end;

implementation
function TX.dep_00587600(I: Integer): TObject; begin Result := nil; end;
destructor TX.Destroy;
var I: Integer;
begin
  for I := 0 to 23 do dep_00587600(I).Free;
end;
end.
