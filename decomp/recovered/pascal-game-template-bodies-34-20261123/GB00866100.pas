unit GB00866100;
interface
type
TV00866100 = class;
TV00866100 = class(TObject)
  function dep_00865328: Integer;
  function sub_00866100(A: Integer): Boolean;
end;
implementation
function TV00866100.dep_00865328: Integer;
begin Result := 0; end;
function TV00866100.sub_00866100(A: Integer): Boolean;
begin
  if (A < 0) or (A >= dep_00865328) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
