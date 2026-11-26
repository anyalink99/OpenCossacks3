unit GB00573F58;
interface
type
TX = class(TObject)
  function dep_00573F18: Integer;
  function dep_00573D24(I: Integer): TObject;
  function sub_00573F58: TObject;
end;
implementation
function TX.dep_00573F18: Integer; begin Result := 0; end;
function TX.dep_00573D24(I: Integer): TObject; begin Result := nil; end;
function TX.sub_00573F58: TObject;
var I: Integer;
begin
  I := dep_00573F18;
  if I < 0 then begin Result := nil; Exit; end;
  Result := dep_00573D24(I);
end;
end.
