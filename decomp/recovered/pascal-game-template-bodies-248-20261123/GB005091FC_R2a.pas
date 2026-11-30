unit GB005091FC_R2a;
interface
uses Classes;
type
TOSWBaseMesh = class(TComponent) end;
TOSWVectorFile = class(TPersistent)
public
  function Owner: TOSWBaseMesh;
end;
implementation
function TOSWVectorFile.Owner: TOSWBaseMesh;
begin
  Result := TOSWBaseMesh(GetOwner);
end;
end.
