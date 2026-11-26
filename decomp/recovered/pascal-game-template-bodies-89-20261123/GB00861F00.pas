unit GB00861F00;
interface
type
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TObject;
  function sub_00861F00(I: Integer): TObject;
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425DE4(I: Integer): TObject; begin Result := nil; end;
function TX.sub_00861F00(I: Integer): TObject;
begin
  if (I >= 0) and (I < dep_00425DDC) then Result := dep_00425DE4(I);
end;
end.
