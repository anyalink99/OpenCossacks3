unit GB00847044;
interface
uses GC008F5D30;
function sub_00847044(const S: string): TE;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function sub_00847044(const S: string): TE;
var T: TE;
begin
  Result := e0;
  for T := Low(TE) to High(TE) do
    if dep_0040BE30(S, dep_008F5D30[T]) then
    begin
      Result := T;
      Break;
    end;
end;
end.
