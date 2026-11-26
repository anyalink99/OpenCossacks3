unit GB005204D8;
interface
type
TY = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  function V2: Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$18-$10-1] of Byte;
  F18: TY;
  function M: Integer;
end;
function dep_0051F558: TY;
implementation
procedure TY.V0; begin end; procedure TY.V1; begin end;
function TY.V2: Integer; begin Result := 0; end;
function dep_0051F558: TY; begin Result := nil; end;
function TX.M: Integer;
begin
  if FC > 0 then Result := dep_0051F558.V2
  else if F18 <> nil then Result := F18.V2
  else Result := 0;
end;
end.
