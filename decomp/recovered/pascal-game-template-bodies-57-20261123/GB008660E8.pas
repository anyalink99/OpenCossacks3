unit GB008660E8;
interface
type
TV008660E8 = class;
TV008660E8 = class(TObject)
  function dep_00865338(P0: Integer): Integer;
  function sub_008660E8(A: Integer): Boolean;
end;
implementation
function TV008660E8.dep_00865338(P0: Integer): Integer;
begin Result := 0; end;
function TV008660E8.sub_008660E8(A: Integer): Boolean;
begin
  Result := (dep_00865338(A) >= 0);
end;
end.
