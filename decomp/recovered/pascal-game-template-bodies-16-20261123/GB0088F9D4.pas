unit GB0088F9D4;
interface
type
TV0088F9D4 = class;
TV0088F9D4 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Boolean;
  procedure sub_0088F9D4;
end;
procedure dep_004AFB9C(P0: Integer); stdcall;
implementation
procedure dep_004AFB9C(P0: Integer); stdcall;
begin end;
procedure TV0088F9D4.sub_0088F9D4;
begin
  if FB8 then Exit;
  dep_004AFB9C(2305);
  FB8 := True;
end;
end.
