//@sub_006FAF48
unit GB006FAF48;
interface
type
TQ = class(TObject)
  function dep_007047AC: Boolean;
  procedure dep_00704E80;
end;
function dep_00703BE8: Boolean;
function dep_00703BFC: TQ;
function sub_006FAF48: Integer;
implementation
function TQ.dep_007047AC: Boolean; begin Result := False; end;
procedure TQ.dep_00704E80; begin end;
function dep_00703BE8: Boolean; begin Result := False; end;
function dep_00703BFC: TQ; begin Result := nil; end;
function sub_006FAF48: Integer;
var R: Integer;
begin
  if dep_00703BE8 and (dep_00703BFC <> nil) and dep_00703BFC.dep_007047AC then
    dep_00703BFC.dep_00704E80;
  Result := R;
end;
end.
