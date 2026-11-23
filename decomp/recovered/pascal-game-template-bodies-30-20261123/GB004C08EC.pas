unit GB004C08EC;
{$G+}
interface
uses GC004C08EC;
type
TV004C08EC = class;
TV004C08EC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  procedure sub_004C08EC;
end;
implementation
procedure TV004C08EC.sub_004C08EC;
begin
  FC := 0;
  dep_009023E0(35092);
end;
end.
