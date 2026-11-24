unit GB007C2FE0;
interface
type
TV007C2FE0 = class;
TV007C2FE0 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  procedure dep_007C2EBC;
  function sub_007C2FE0: Integer;
end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
implementation
procedure TV007C2FE0.dep_007C2EBC;
begin end;
procedure dep_008CE250(P0: Boolean; P1: Integer);
begin end;
function TV007C2FE0.sub_007C2FE0: Integer;
begin
  if F54 < 0 then begin
dep_007C2EBC;
end;
  dep_008CE250((F54 >= 0), 0);
  Result := F54;
end;
end.
