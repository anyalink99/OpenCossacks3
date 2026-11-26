unit GB00551B54;
interface
type
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
TXBaseActor = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: TL;
  function AnimationsStored: Boolean;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TXBaseActor.AnimationsStored: Boolean;
begin
  if F120 <> nil then Result := F120.dep_00425DDC > 0 else Result := False;
end;
end.