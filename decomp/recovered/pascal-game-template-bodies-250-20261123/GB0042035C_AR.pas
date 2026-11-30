unit GB0042035C_AR;
interface
function FindVarData(const V: Variant): PVarData;
implementation
function FindVarData(const V: Variant): PVarData;
begin
  Result := @TVarData(V);
  while Result.VType = varByRef or varVariant do
    Result := PVarData(Result.VPointer);
end;
end.
