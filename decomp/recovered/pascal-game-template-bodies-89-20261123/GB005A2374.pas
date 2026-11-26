//@TS.sub_005A2374
unit GB005A2374;
interface
type
TS = class(TObject)
  function sub_005A2374(W: Word): Integer;
end;
var dep_009038CC: array[0..255] of Byte;
implementation
function TS.sub_005A2374(W: Word): Integer;
var I: Integer;
begin
  Result := 0;
  if W < 1 then W := 1;
  for I := W to 255 do
    if (dep_009038CC[I] and $80) <> 0 then begin
      Result := I;
      Exit;
    end;
end;
end.
