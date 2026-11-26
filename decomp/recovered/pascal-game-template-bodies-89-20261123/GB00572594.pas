unit GB00572594;
{$G+}
interface
uses GC00572594;
type
TX = class(TObject)
  Pad0: array[0..$328-5] of Byte;
  F328: Boolean;
  Pad1: array[0..$334-$329-1] of Byte;
  F334: Boolean;
  function sub_00572594(P: Integer): Boolean;
end;
implementation
function TX.sub_00572594(P: Integer): Boolean;
var L: Integer;
begin
  if F328 then Result := F334
  else if P <> 0 then begin
    dep_009034F8(P, $1007, L);
    Result := L <> 0;
  end else Result := False;
end;
end.
