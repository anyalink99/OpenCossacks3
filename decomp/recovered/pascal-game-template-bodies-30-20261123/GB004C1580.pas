unit GB004C1580;
{$G+}
interface
uses GC004C1580;
type
TV004C1580 = class;
TV004C1580 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  procedure sub_004C1580;
end;
implementation
procedure TV004C1580.sub_004C1580;
begin
  dep_00902BDC(36160, 0);
  FC := 0;
end;
end.
