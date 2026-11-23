unit GB0059569C;
interface
type
TV0059569C = class;
TV0059569C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(P0: Integer): Integer;
  function sub_0059569C(A: Integer): Integer;
end;
implementation
function TV0059569C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0059569C.dep_00425DE4(P0: Integer): Integer;
begin Result := 0; end;
function TV0059569C.sub_0059569C(A: Integer): Integer;
begin
  if (A >= 0) and (A < dep_00425DDC) then begin
Result := dep_00425DE4(A);
Exit;
end;
  Result := 0;
end;
end.
