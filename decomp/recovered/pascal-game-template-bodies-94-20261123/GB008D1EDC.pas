unit GB008D1EDC;
//va=8D1EDC
//size=31
//sym=TX.sub_008D1EDC
//keep=@TX.sub_008D1EDC
interface
type
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: WideString;
  procedure dep_008D1CF8;
  procedure dep_008D20D0;
  procedure sub_008D1EDC;
end;
implementation
procedure TX.dep_008D1CF8; begin end;
procedure TX.dep_008D20D0; begin end;
procedure TX.sub_008D1EDC;
begin
  dep_008D1CF8;
  if F48 <> '' then dep_008D20D0;
end;
end.
