unit GB0082ABE0b;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TA = record A, B: array[0..3] of TVec3; end;
PA = ^TA;
TX = class(TObject)
  F4: array[0..5] of TVec4;
  F64: TA;
  procedure sub_0082ABE0;
end;
var
  dep_008FBD00: Pointer;
procedure dep_004A229C(var V: TVec4; M: Pointer);
procedure dep_004A21A0(var V: TVec3; M: Pointer);
implementation
procedure dep_004A229C(var V: TVec4; M: Pointer); begin end;
procedure dep_004A21A0(var V: TVec3; M: Pointer); begin end;
procedure TX.sub_0082ABE0;
var I: Byte;
begin
  for I := 0 to 5 do
    dep_004A229C(F4[I], dep_008FBD00);
  for I := 0 to 3 do begin
    with F64 do begin
      dep_004A21A0(A[I], dep_008FBD00);
      dep_004A21A0(B[I], dep_008FBD00);
    end;
  end;
end;
end.
