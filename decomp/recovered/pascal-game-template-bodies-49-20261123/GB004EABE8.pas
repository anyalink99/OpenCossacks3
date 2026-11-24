unit GB004EABE8;
interface
type
TV004EABE8 = class;
TV004EABE8 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: AnsiString;
  procedure sub_004EABE8(var A: AnsiString);
end;
implementation
procedure TV004EABE8.sub_004EABE8(var A: AnsiString);
begin
  A := F38;
end;
end.
