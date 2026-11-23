unit GB00859A98;
interface
type
TV00859A98 = class;
TV00859A98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..11] of Byte;
  F1C: Byte;
  procedure sub_00859A98(const A: AnsiString);
end;
implementation
procedure TV00859A98.sub_00859A98(const A: AnsiString);
begin
  FC := A;
  F1C := 1;
end;
end.
