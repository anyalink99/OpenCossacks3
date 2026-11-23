unit GB0083B118;
interface
type
TV0083B118 = class;
TW0083B118_1 = class;
TV0083B118 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TW0083B118_1;
  procedure sub_0083B118(A: Byte);
end;
TW0083B118_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
end;
implementation
procedure TV0083B118.sub_0083B118(A: Byte);
begin
  F1C := A;
  F20.F10 := A;
end;
end.
