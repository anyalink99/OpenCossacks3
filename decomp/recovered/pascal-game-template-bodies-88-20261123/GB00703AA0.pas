unit GB00703AA0;
interface
type
TF = class(TObject)
  procedure dep_00892FA4;
end;
TG = class(TObject)
  Pad0: array[0..$28C-5] of Byte;
  F28C: TF;
  F290: Int64;
  procedure dep_00704920(A, B: Byte);
end;
var dep_0090512C: TG;
procedure sub_00703AA0(B: Byte); cdecl;
implementation
procedure TF.dep_00892FA4; begin end;
procedure TG.dep_00704920(A, B: Byte); begin end;
procedure sub_00703AA0(B: Byte); cdecl;
begin
  if (B = 1) and (dep_0090512C <> nil) and (dep_0090512C.F28C <> nil) then
    dep_0090512C.F28C.dep_00892FA4;
  if dep_0090512C <> nil then begin
    dep_0090512C.F290 := 0;
    dep_0090512C.F28C := nil;
    dep_0090512C.dep_00704920(3, B);
  end;
end;
end.
