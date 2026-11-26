unit GB006F8E78;
interface
function sub_006F8E78(A: Integer): string;
implementation
function sub_006F8E78(A: Integer): string;
begin
  case A and $7F of
    0: Result := 'UniverseInvalid';
    1: Result := 'UniversePublic';
    2: Result := 'UniverseBeta';
    3: Result := 'UniverseInternal';
    4: Result := 'UniverseDev';
    5: Result := 'UniverseM';
  end;
end;
end.
