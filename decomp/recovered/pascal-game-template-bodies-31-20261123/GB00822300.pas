unit GB00822300;
interface
type
TV00822300 = class;
TV00822300 = class(TObject)
  procedure dep_008223C4;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): Integer;
  procedure dep_00822398(P0: Integer);
  procedure sub_00822300;
end;
implementation
procedure TV00822300.dep_008223C4;
begin end;
function TV00822300.dep_004C9D90: Integer;
begin Result := 0; end;
function TV00822300.dep_004C9D70(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00822300.dep_00822398(P0: Integer);
begin end;
procedure TV00822300.sub_00822300;
var L0: Integer; I1: Integer;
begin
  dep_008223C4;
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
dep_00822398(dep_004C9D70(I1));
end;
end;
end.
