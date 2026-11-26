unit GB00891660;
interface
var dep_008FB280: Boolean;
var dep_009052F4: Double;
procedure dep_00891630(var C: Int64);
procedure dep_00891638(var F: Int64);
function sub_00891660(A: Int64): Double;
implementation
procedure dep_00891630(var C: Int64); begin end;
procedure dep_00891638(var F: Int64); begin end;
function sub_00891660(A: Int64): Double;
var C, F: Int64;
begin
  dep_00891630(C);
  if not dep_008FB280 then
  begin
    dep_00891638(F);
    dep_009052F4 := 1 / F;
    dep_008FB280 := True;
  end;
  Result := (C - A) * dep_009052F4;
end;
end.
