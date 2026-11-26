unit GB00530E14;
interface
type
TS = set of 0..31;
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  function V14(P: Integer; S: TS; B, A: Integer): Integer; virtual; abstract;
end;
TX = class(TObject)
  function dep_0052F550: TV;
  function sub_00530E14(A, B: Integer): Integer;
end;
implementation
function TX.dep_0052F550: TV; begin Result := nil; end;
function TX.sub_00530E14(A, B: Integer): Integer;
begin
  if dep_0052F550 <> nil then Result := dep_0052F550.V14(0, [3, 7, 9], B, A)
  else Result := 0;
end;
end.
