unit GB0074E428;
interface
type
TW0074E428_0 = class;
TW0074E428_1 = class;
TV0074E428 = class;
TW0074E428_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: AnsiString;
end;
TW0074E428_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0074E428_0;
end;
TV0074E428 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0074E428_1;
  procedure sub_0074E428(A: AnsiString; B: Integer);
end;
implementation
procedure TV0074E428.sub_0074E428(A: AnsiString; B: Integer);
begin
  F14.F5C.F44 := A;
end;
end.
