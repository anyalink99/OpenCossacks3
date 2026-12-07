library SubrangeWitness;
uses Forms;
function Probe: Pointer;
begin
  Result := TypeInfo(TBorderStyle);
end;
exports Probe;
begin
end.
