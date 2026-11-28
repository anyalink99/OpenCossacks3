unit GB00404944;
interface
function _AfterConstruction(Instance: TObject): TObject;
implementation
function _AfterConstruction(Instance: TObject): TObject;
begin
  Instance.AfterConstruction;
  Result := Instance;
end;
end.
