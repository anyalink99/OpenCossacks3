unit GB0088FB78;
interface
type
TE = 0..127;
TX = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: TE;
  F131: TE;
  F132: TE;
  F133: TE;
  procedure sub_0088FB78(A, B: TE);
end;
procedure dep_004AFB14(S, D: Cardinal); stdcall;
var dep_008FB1AC: array[0..31] of Cardinal;
implementation
procedure dep_004AFB14(S, D: Cardinal); stdcall; begin end;
procedure TX.sub_0088FB78(A, B: TE);
begin
  if (A <> F130) or (B <> F132) then begin
    F130 := A;
    F132 := B;
    F131 := A;
    F133 := B;
    dep_004AFB14(dep_008FB1AC[A], dep_008FB1AC[B]);
  end;
end;
end.
