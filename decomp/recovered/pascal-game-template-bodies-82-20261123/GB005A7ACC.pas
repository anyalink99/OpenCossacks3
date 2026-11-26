unit GB005A7ACC;
interface
type
TX = class(TObject)
  Pad0: array[0..$1C0-5] of Byte;
  F1C0: AnsiString;
  Pad1: array[0..$280-$1C4-1] of Byte;
  F280: Integer;
  procedure sub_005A7ACC(V: Integer);
end;
implementation
procedure TX.sub_005A7ACC(V: Integer);
begin
  F280 := V;
  if (F280 <> 0) and (Length(F1C0) > F280) then
    Delete(F1C0, F280, Length(F1C0));
end;
end.
