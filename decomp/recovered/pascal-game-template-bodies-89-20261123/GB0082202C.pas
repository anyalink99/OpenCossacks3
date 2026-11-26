unit GB0082202C;
//SYM TX.sub_0082202C
interface
type
TX = class(TObject)
  Pad0: array[0..$198-5] of Byte;
  F198: Integer;
  F19C: Boolean;
  procedure sub_0082202C(B: Boolean);
end;
implementation
procedure TX.sub_0082202C(B: Boolean);
begin
  if B <> F19C then begin
    if not B then F198 := 0;
    F19C := B;
  end;
end;
end.
