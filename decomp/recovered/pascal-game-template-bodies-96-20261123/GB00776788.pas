unit GB00776788;
{$G+}
interface
uses GC00776788;
type
TD0082AAB4 = class(TObject)
  constructor dep_0082AAB4;
end;
TD0082AAB4C = class of TD0082AAB4;
TP00776788 = class(TObject)
  constructor Create;
end;
TX = class(TP00776788)
  Pad0: array[0..$AC-$4-1] of Byte;
  FAC: Integer;
  FB0: TVec4;
  FC0: TD0082AAB4;
  FC4: Single;
  FC8: TVec4;
  FD8: Boolean;
  FD9: Boolean;
  procedure dep_004CC3C0(B: Boolean);
  constructor Create;
end;
var dep_0082888C: TD0082AAB4C;
implementation
constructor TD0082AAB4.dep_0082AAB4; begin end;
constructor TP00776788.Create; begin end;
procedure TX.dep_004CC3C0(B: Boolean); begin end;
constructor TX.Create;
begin
  inherited Create;
  FC0 := dep_0082888C.dep_0082AAB4;
  FAC := 0;
  FB0 := dep_008F58EC;
  FC4 := 0.05;
  FC8 := dep_008F594C;
  dep_004CC3C0(True);
  FD8 := False;
  FD9 := False;
end;
end.
