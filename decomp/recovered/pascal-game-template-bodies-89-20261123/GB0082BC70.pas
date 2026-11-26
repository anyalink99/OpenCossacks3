unit GB0082BC70;
//SYM TX.sub_0082BC70
interface
type
TS8 = set of 0..7;
TA = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TS8;
end;
TX = class(TObject)
  F4: TA;
  Pad0: array[0..$9C-9] of Byte;
  F9C: Integer;
  procedure sub_0082BC70;
end;
implementation
procedure TX.sub_0082BC70;
begin
  F9C := 0;
  with F4 do
    if 4 in F54 then F54 := F54 - [4];
end;
end.
