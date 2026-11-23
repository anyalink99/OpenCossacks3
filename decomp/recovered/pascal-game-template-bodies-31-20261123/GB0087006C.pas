unit GB0087006C;
interface
type
TV0087006C = class;
TW0087006C_1 = class;
TV0087006C = class(TObject)
  F4: TW0087006C_1;
  function dep_008700B0: Integer;
  function sub_0087006C(A: Integer): Integer;
end;
TW0087006C_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
end;
implementation
function TV0087006C.dep_008700B0: Integer;
begin Result := 0; end;
function TW0087006C_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
function TV0087006C.sub_0087006C(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_008700B0 then begin
Result := F4.dep_0089DF30(A);
Exit;
end;
end;
  Result := 0;
end;
end.
