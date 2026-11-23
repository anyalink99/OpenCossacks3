unit GB0074E578;
interface
type
TW0074E578_0 = class;
TW0074E578_1 = class;
TV0074E578 = class;
TW0074E578_0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: AnsiString;
end;
TW0074E578_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0074E578_0;
end;
TV0074E578 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0074E578_1;
  procedure sub_0074E578(A: AnsiString; B: Integer);
end;
implementation
procedure TV0074E578.sub_0074E578(A: AnsiString; B: Integer);
begin
  F14.F5C.F50 := A;
end;
end.
