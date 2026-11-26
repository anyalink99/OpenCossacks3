unit GB00629BE4;
interface
type
TI = class(TObject)
  procedure dep_00628784(A: TObject);
end;
TIA = array[0..0] of TI;
PIA = ^TIA;
TL = class(TObject)
  F4: Integer;
  F8: PIA;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_004CC5C8: TObject;
  procedure M;
end;
implementation
procedure TI.dep_00628784(A: TObject); begin end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.M;
var O: TObject; I: Integer;
begin
  O := dep_004CC5C8;
  if O <> nil then
    for I := 0 to FC.FC - 1 do
      FC.F8^[I].dep_00628784(O);
end;
end.
