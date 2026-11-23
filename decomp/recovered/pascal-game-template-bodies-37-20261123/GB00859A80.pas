unit GB00859A80;
interface
type
TV00859A80 = class;
TV00859A80 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..15] of Byte;
  F1C: Byte;
  procedure sub_00859A80(const A: AnsiString);
end;
implementation
procedure TV00859A80.sub_00859A80(const A: AnsiString);
begin
  F8 := A;
  F1C := 1;
end;
end.
