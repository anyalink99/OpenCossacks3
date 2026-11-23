unit GB004CA518;
interface
type
TV004CA518 = class;
TW004CA518_1 = class;
TV004CA518 = class(TObject)  function dep_004CA154: Integer; procedure sub_004CA518(A: TW004CA518_1; B: Integer); end;
TW004CA518_1 = class(TObject)  procedure dep_004A4814(P0: Integer; P1: Integer); end;
implementation
function TV004CA518.dep_004CA154: Integer;
begin Result := 0; end;
procedure TW004CA518_1.dep_004A4814(P0: Integer; P1: Integer);
begin end;
procedure TV004CA518.sub_004CA518(A: TW004CA518_1; B: Integer);
begin A.dep_004A4814(dep_004CA154, B); end;
end.
