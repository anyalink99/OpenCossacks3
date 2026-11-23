unit GB004CA4D8;
interface
type
TV004CA4D8 = class;
TW004CA4D8_1 = class;
TV004CA4D8 = class(TObject)  function dep_004CA27C: Integer; procedure sub_004CA4D8(A: TW004CA4D8_1; B: Integer); end;
TW004CA4D8_1 = class(TObject)  procedure dep_004A4814(P0: Integer; P1: Integer); end;
implementation
function TV004CA4D8.dep_004CA27C: Integer;
begin Result := 0; end;
procedure TW004CA4D8_1.dep_004A4814(P0: Integer; P1: Integer);
begin end;
procedure TV004CA4D8.sub_004CA4D8(A: TW004CA4D8_1; B: Integer);
begin A.dep_004A4814(dep_004CA27C, B); end;
end.
