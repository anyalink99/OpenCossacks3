unit GB0088FB14;
//SYM TX.sub_0088FB14
interface
type
TX = class(TObject)
  Pad0: array[0..$115-5] of Byte;
  F115: Byte;
  procedure sub_0088FB14(B: Byte);
end;
var dep_008FB18C: array[Byte] of Integer;
procedure dep_004AFB5C(A: Integer); stdcall;
implementation
procedure dep_004AFB5C(A: Integer); stdcall; begin end;
procedure TX.sub_0088FB14(B: Byte);
begin
  if F115 <> B then begin
    F115 := B;
    dep_004AFB5C(dep_008FB18C[B]);
  end;
end;
end.
