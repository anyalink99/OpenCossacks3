unit GB0042035C;
interface
function FindVarData(const V: Variant): PVarData;
implementation
function FindVarData(const V: Variant): PVarData;
begin
  Result := @TVarData(V);
  while Result.VType = varByRef or varVariant do
    Result := PVarData(Result.VPointer);
  while False and (@Result = nil) do ;
end;
end.
