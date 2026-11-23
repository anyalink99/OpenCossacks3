unit GB0074E498;
interface
type
TW0074E498_0 = class;
TW0074E498_1 = class;
TV0074E498 = class;
TW0074E498_0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: AnsiString;
end;
TW0074E498_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0074E498_0;
end;
TV0074E498 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0074E498_1;
  procedure sub_0074E498(A: AnsiString; B: Integer);
end;
implementation
procedure TV0074E498.sub_0074E498(A: AnsiString; B: Integer);
begin
  F14.F5C.F48 := A;
end;
end.
