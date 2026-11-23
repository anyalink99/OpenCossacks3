unit GB0056E0C8;
{$G+}
interface
uses GC0056E0C8;
type
TW0056E0C8_0 = class;
TW0056E0C8_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TV0056E0C8 = class(TObject) procedure sub_0056E0C8(A: TW0056E0C8_0; B: Integer); end;
implementation
procedure TV0056E0C8.sub_0056E0C8(A: TW0056E0C8_0; B: Integer);
begin
  dep_009031E0(A.F1C, B);
end;
end.
