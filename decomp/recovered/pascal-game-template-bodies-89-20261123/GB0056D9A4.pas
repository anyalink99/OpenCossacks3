unit GB0056D9A4;
{$G+}
interface
uses GC0056D9A4;
type
TX = class(TObject)
  Pad0: array[0..$85-5] of Byte;
  F85: Boolean;
  procedure sub_0056D9A4;
end;
procedure dep_0056D680;
implementation
procedure dep_0056D680; begin end;
procedure TX.sub_0056D9A4;
begin
  dep_009031B4(-3);
  dep_009030FC;
  dep_0056D680;
  F85 := False;
end;
end.
