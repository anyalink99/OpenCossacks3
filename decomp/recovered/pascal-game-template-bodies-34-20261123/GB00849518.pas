unit GB00849518;
interface
type
TW00849518_0 = class;
TV00849518 = class;
TW00849518_2 = class;
TW00849518_0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00849334(P0: Integer): Integer;
  function dep_00849430: Integer;
end;
TV00849518 = class(TObject)
  function dep_00849500(P0: Integer): Boolean;
  function dep_0084935C: TW00849518_2;
  procedure dep_00849414(P0: Integer);
  procedure sub_00849518(A: TW00849518_0);
end;
TW00849518_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
function dep_00425A7C(P0: Integer): Integer;
implementation
function TW00849518_0.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00849518_0.dep_00849334(P0: Integer): Integer;
begin Result := 0; end;
function TW00849518_0.dep_00849430: Integer;
begin Result := 0; end;
function TV00849518.dep_00849500(P0: Integer): Boolean;
begin Result := False; end;
function TV00849518.dep_0084935C: TW00849518_2;
begin Result := nil; end;
procedure TV00849518.dep_00849414(P0: Integer);
begin end;
procedure TW00849518_2.V0;
begin end;
procedure TW00849518_2.V1;
begin end;
procedure TW00849518_2.V2(P0: Integer);
begin end;
function dep_00425A7C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00849518.sub_00849518(A: TW00849518_0);
var L0: Integer; I1: Integer; S0: TW00849518_2;
begin
  if A = nil then Exit;
  L0 := A.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if not dep_00849500(A.dep_00849334(I1)) then begin
S0 := dep_0084935C;
S0.V2(A.dep_00849334(I1));
if dep_00425A7C(A.dep_00849334(I1)) = A.dep_00849430 then begin
dep_00849414(dep_00425A7C(Integer(S0)));
end;
end;
end;
end;
end.
