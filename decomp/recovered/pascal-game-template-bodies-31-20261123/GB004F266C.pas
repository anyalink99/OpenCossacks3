unit GB004F266C;
interface
type
TV004F266C = class;
TV004F266C = class(TObject)
  function dep_004F26A0: Integer;
  function dep_004F268C(P0: Integer): Integer;
  function sub_004F266C: Integer;
end;
implementation
function TV004F266C.dep_004F26A0: Integer;
begin Result := 0; end;
function TV004F266C.dep_004F268C(P0: Integer): Integer;
begin Result := 0; end;
function TV004F266C.sub_004F266C: Integer;
var T0: Integer;
begin
  T0 := dep_004F26A0;
  if T0 >= 0 then begin
Result := dep_004F268C(T0);
Exit;
end;
  Result := 0;
end;
end.
