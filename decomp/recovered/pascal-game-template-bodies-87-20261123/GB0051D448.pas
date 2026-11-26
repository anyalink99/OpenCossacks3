unit GB0051D448;
interface
type
TDSProgram = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: set of 0..7;
  Pad1: array[0..$64-$12-1] of Byte;
  F64: Pointer;
  procedure dep_0051F98C(A: Pointer; B: Pointer);
  procedure sub_0051D448(A: Pointer; B: Pointer);
end;
implementation
procedure TDSProgram.dep_0051F98C(A: Pointer; B: Pointer); begin end;
procedure TDSProgram.sub_0051D448(A: Pointer; B: Pointer);
begin
  if not (7 in F11) then begin
    if F64 = B then F64 := nil;
    dep_0051F98C(A, B);
  end;
end;
end.