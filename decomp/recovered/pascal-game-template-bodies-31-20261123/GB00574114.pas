unit GB00574114;
interface
type
TV00574114 = class;
TV00574114 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00573D24(P0: Integer): Integer;
  procedure sub_00574114;
end;
procedure dep_00573A88(P0: Integer; P1: Integer);
implementation
function TV00574114.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00574114.dep_00573D24(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00573A88(P0: Integer; P1: Integer);
begin end;
procedure TV00574114.sub_00574114;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00573A88(dep_00573D24(I1), 0);
end;
end;
end.
