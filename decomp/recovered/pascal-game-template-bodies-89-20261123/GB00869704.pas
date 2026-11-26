unit GB00869704;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
  function sub_00869704(P: TObject): Boolean;
end;
TC008670D4 = class(TX)
end;
implementation
function TX.sub_00869704(P: TObject): Boolean;
begin
  Result := F58 = P;
  if not Result and (F58 is TC008670D4) then Result := TC008670D4(F58).sub_00869704(P);
end;
end.
