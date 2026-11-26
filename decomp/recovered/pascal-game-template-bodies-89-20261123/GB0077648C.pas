unit GB0077648C;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
  F34: Single;
  Pad1: array[0..$40-$38-1] of Byte;
  F40: Integer;
  procedure sub_0077648C(P: Integer; V: Single);
end;
implementation
procedure TX.sub_0077648C(P: Integer; V: Single);
begin
  if F30 <= 0 then begin
    F30 := V;
    F40 := P;
    F34 := 0;
  end;
end;
end.
