unit GB0074E508;
interface
type
TW0074E508_0 = class;
TW0074E508_1 = class;
TV0074E508 = class;
TW0074E508_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: AnsiString;
end;
TW0074E508_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0074E508_0;
end;
TV0074E508 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0074E508_1;
  procedure sub_0074E508(A: AnsiString; B: Integer);
end;
implementation
procedure TV0074E508.sub_0074E508(A: AnsiString; B: Integer);
begin
  F14.F5C.F4C := A;
end;
end.
