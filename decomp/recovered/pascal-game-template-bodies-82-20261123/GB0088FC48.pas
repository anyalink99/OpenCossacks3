unit GB0088FC48;
interface
type
TX = class(TObject)
  Pad: array[0..$140-5] of Byte;
  F140: Single;
  F144: Single;
  procedure sub_0088FC48(A, B: Single);
end;
procedure dep_004AFC14(A, B: Single); stdcall;
implementation
procedure dep_004AFC14(A, B: Single); stdcall; begin end;
procedure TX.sub_0088FC48(A, B: Single);
begin
  if (A <> F140) or (B <> F144) then begin
    F140 := A;
    F144 := B;
    dep_004AFC14(A, B);
  end;
end;
end.
