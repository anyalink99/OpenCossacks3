unit GB0068A2AC;
interface
type
TG = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0084A150(A2, A1: Integer; A3: Boolean);
end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
procedure sub_0068A2AC(A1, A2: Integer; A3: Boolean); stdcall;
var dep_00904900: TG;
implementation
procedure TG.dep_0084A150(A2, A1: Integer; A3: Boolean); begin end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
procedure sub_0068A2AC(A1, A2: Integer; A3: Boolean); stdcall;
var A2A: Integer absolute A2;
begin
  if dep_0050FBA0(A1, 0, dep_00904900.F8 - 1) and dep_0050FBA0(A2, 0, dep_00904900.FC - 1) then
    dep_00904900.dep_0084A150(A2, A1, A3);
end;
end.
