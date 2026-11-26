unit GB008D1EFC;
interface
type
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: WideString;
  procedure dep_008D1D00;
  procedure dep_008D20D0;
  procedure sub_008D1EFC;
end;
implementation
procedure TX.dep_008D1D00; begin end;
procedure TX.dep_008D20D0; begin end;
procedure TX.sub_008D1EFC;
begin
  dep_008D1D00;
  if F48 <> '' then dep_008D20D0;
end;
end.
