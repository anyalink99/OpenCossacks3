unit GB004C1564;
{$G+}
interface
uses GC004C1564;
type
TV004C1564 = class;
TV004C1564 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Byte;
  procedure sub_004C1564;
end;
implementation
procedure TV004C1564.sub_004C1564;
begin
  dep_00902BDC(36160, F8);
  FC := 1;
end;
end.
