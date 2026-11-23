unit GB0055DDA4;
interface
type
TW0055DDA4_0 = class;
TV0055DDA4 = class;
TW0055DDA4_0 = class(TObject)
  procedure dep_004C0710;
end;
TV0055DDA4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0055DDA4_0;
  Pad1: array[0..119] of Byte;
  F88: Integer;
  procedure sub_0055DDA4;
end;
procedure dep_004C0710(P0: Integer);
implementation
procedure TW0055DDA4_0.dep_004C0710;
begin end;
procedure dep_004C0710(P0: Integer);
begin end;
procedure TV0055DDA4.sub_0055DDA4;
var T0: Integer;
begin
  FC.dep_004C0710;
  T0 := F88;
  if Pointer(T0) = nil then Exit;
  dep_004C0710(T0);
end;
end.
