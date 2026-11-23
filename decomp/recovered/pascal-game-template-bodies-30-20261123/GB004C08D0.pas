unit GB004C08D0;
{$G+}
interface
uses GC004C08D0;
type
TV004C08D0 = class;
TV004C08D0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Byte;
  procedure sub_004C08D0;
end;
implementation
procedure TV004C08D0.sub_004C08D0;
begin
  dep_009023DC(35092, F8);
  FC := 1;
end;
end.
