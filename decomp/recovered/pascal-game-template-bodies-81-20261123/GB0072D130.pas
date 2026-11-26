unit GB0072D130;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C, F20, F24, F28: Integer;
  procedure sub_0072D130(A: Integer; var V: TVec3);
end;
var dep_008FC358: ^TVec3;
var dep_008FC834: ^TVec3;
procedure dep_004A3564(const A: TVec3; var R: TVec3);
implementation
procedure dep_004A3564(const A: TVec3; var R: TVec3); begin end;
procedure TX.sub_0072D130(A: Integer; var V: TVec3);
begin
  if A = F1C then
  begin
    V := dep_008FC358^;
    Exit;
  end;
  if A = F20 then
    dep_004A3564(dep_008FC358^, V)
  else if A = F28 then
    V := dep_008FC834^
  else if A = F24 then
    dep_004A3564(dep_008FC834^, V)
  else
    V := dep_008FC834^;
end;
end.
