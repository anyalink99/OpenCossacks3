unit GB0055B850;
interface
type
TV0055B850 = class;
TV0055B850 = class(TObject)
  function dep_0055B8AC: Integer;
  function dep_0055B870(P0: Integer): Integer;
  function sub_0055B850: Integer;
end;
implementation
function TV0055B850.dep_0055B8AC: Integer;
begin Result := 0; end;
function TV0055B850.dep_0055B870(P0: Integer): Integer;
begin Result := 0; end;
function TV0055B850.sub_0055B850: Integer;
var T0: Integer;
begin
  T0 := dep_0055B8AC;
  if T0 >= 0 then begin
Result := dep_0055B870(T0);
Exit;
end;
  Result := 0;
end;
end.
