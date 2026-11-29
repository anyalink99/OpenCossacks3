unit GB00706484;
interface
type
TC004E8D80 = class(TObject) end;
TX = class(TObject)
  function sub_00706484(O: TObject): TObject;
end;
implementation
function TX.sub_00706484(O: TObject): TObject;
var R: TObject;
begin
  try
    R := O;
    if not (R is TC004E8D80) then R := nil;
  except
    R := nil;
  end;
  Result := R;
end;
end.
