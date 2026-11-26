unit GB004C116C;
interface
type
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Pointer;
  Pad1: array[0..$18-$C-1] of Byte;
  F18: Boolean;

  procedure sub_004C116C;
end;
procedure dep_004B0304;
procedure dep_004AFBB4;
implementation
procedure dep_004AFBB4; begin end;
procedure dep_004B0304; begin end;
procedure TX.sub_004C116C;
begin
  dep_004AFBB4;
  F8 := nil;
  F18 := False;
  dep_004B0304;
end;
end.
