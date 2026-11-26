unit GB0085AE08;
//SYM TX.sub_0085AE08
interface
type
TX = class(TObject)
  Pad0: array[0..$9C-5] of Byte;
  F9C: Integer;
  FA0: array[1..100] of Pointer;
  procedure dep_0085B184(P: Pointer);
  procedure sub_0085AE08;
end;
implementation
procedure TX.dep_0085B184(P: Pointer); begin end;
procedure TX.sub_0085AE08;
begin
  if F9C > 0 then begin
    dep_0085B184(FA0[F9C]);
    Dec(F9C);
  end;
end;
end.
