unit GB0040AB38;
interface
type
TV0040AB38 = class(TObject) procedure sub_0040AB38; end;
var dep_008F27E4: Byte;
function dep_0040A944: Integer;
function dep_0040A528(P0: Integer): Boolean;
procedure dep_0040AAB0;
implementation
function dep_0040A944: Integer;
begin Result := 0; end;
function dep_0040A528(P0: Integer): Boolean;
begin Result := False; end;
procedure dep_0040AAB0;
begin end;
procedure TV0040AB38.sub_0040AB38;
begin
  if dep_008F27E4 <> 0 then Exit;
  dep_008F27E4 := 1;
  if not dep_0040A528(dep_0040A944) then Exit;
  dep_0040AAB0;
end;
end.
