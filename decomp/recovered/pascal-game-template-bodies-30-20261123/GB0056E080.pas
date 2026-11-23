unit GB0056E080;
{$G+}
interface
uses GC0056E080;
type
TW0056E080_0 = class;
TW0056E080_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
end;
TV0056E080 = class(TObject) procedure sub_0056E080(A: TW0056E080_0); end;
implementation
procedure TV0056E080.sub_0056E080(A: TW0056E080_0);
begin
  dep_00903218(A.F1C);
end;
end.
