unit GB00835508;
interface
type
TV00835508 = class(TObject) procedure sub_00835508(A: Integer; B: Integer); end;
function dep_00514920: Integer;
procedure dep_00515E40(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00514920: Integer;
begin Result := 0; end;
procedure dep_00515E40(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV00835508.sub_00835508(A: Integer; B: Integer);
begin
  if dep_00514920 = 0 then Exit;
  dep_00515E40(dep_00514920, A, B);
end;
end.
