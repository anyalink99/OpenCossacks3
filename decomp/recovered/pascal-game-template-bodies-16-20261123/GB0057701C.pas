unit GB0057701C;
interface
type
TV0057701C = class;
TV0057701C = class(TObject)
  function dep_00424DAC(P0: Integer): Integer;
  procedure dep_00424BA4(P0: Integer);
  procedure sub_0057701C(A: Integer);
end;
implementation
function TV0057701C.dep_00424DAC(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0057701C.dep_00424BA4(P0: Integer);
begin end;
procedure TV0057701C.sub_0057701C(A: Integer);
begin
  if dep_00424DAC(A) >= 0 then Exit;
  dep_00424BA4(A);
end;
end.
