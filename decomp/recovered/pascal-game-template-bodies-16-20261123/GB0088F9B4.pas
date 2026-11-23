unit GB0088F9B4;
interface
type
TV0088F9B4 = class;
TV0088F9B4 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Boolean;
  procedure sub_0088F9B4;
end;
procedure dep_004AFB9C(P0: Integer); stdcall;
implementation
procedure dep_004AFB9C(P0: Integer); stdcall;
begin end;
procedure TV0088F9B4.sub_0088F9B4;
begin
  if not FB8 then Exit;
  dep_004AFB9C(2304);
  FB8 := False;
end;
end.
