unit GB0088F3C4;
interface
type
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: Cardinal;
  FB4: Cardinal;
  procedure sub_0088F3C4;
end;
procedure dep_004AFC0C(Face, Mode: Cardinal); stdcall;
implementation
procedure dep_004AFC0C(Face, Mode: Cardinal); stdcall; begin end;
procedure TX.sub_0088F3C4;
begin
  FB0 := $1B02;
  FB4 := FB0;
  dep_004AFC0C($408, FB0);
end;
end.
