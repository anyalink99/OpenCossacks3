unit GB007C2FBC;
interface
type
TV007C2FBC = class;
TV007C2FBC = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
  procedure dep_007C2DBC;
  function sub_007C2FBC: Integer;
end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
implementation
procedure TV007C2FBC.dep_007C2DBC;
begin end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
begin end;
function TV007C2FBC.sub_007C2FBC: Integer;
begin
  if F58 < 0 then begin
dep_007C2DBC;
end;
  dep_008CE250((F58 >= 0), 0);
  Result := F58;
end;
end.
