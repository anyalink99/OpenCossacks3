library DwsProbe;
uses dws2Comp;
function CreateScript: Pointer;
begin
Result := TDelphiWebScriptII.Create(nil);
end;
exports CreateScript;
begin end.
