unit GB004A2040;
interface
type
TY = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5(A, B: Integer): Integer; virtual;
end;
TX = class(TObject)
  F4: TY;
  function dep_00427D9C(A, B: Integer): Integer;
  function sub_004A2040(A, B: Integer): Integer;
end;
implementation
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4; begin end;
function TY.V5(A, B: Integer): Integer; begin Result := 0; end;
function TX.dep_00427D9C(A, B: Integer): Integer; begin Result := 0; end;
function TX.sub_004A2040(A, B: Integer): Integer;
var Y: TY;
begin
  Y := F4;
  if Y <> nil then Result := Y.V5(A, B) else Result := dep_00427D9C(A, B);
end;
end.
