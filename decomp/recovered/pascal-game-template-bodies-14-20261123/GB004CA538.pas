unit GB004CA538;
interface
type
TV004CA538 = class;
TW004CA538_1 = class;
TV004CA538 = class(TObject)  function dep_004CA154: Integer; procedure sub_004CA538(A: TW004CA538_1; B: Integer); end;
TW004CA538_1 = class(TObject)  procedure dep_004A4910(P0: Integer; P1: Integer); end;
implementation
function TV004CA538.dep_004CA154: Integer;
begin Result := 0; end;
procedure TW004CA538_1.dep_004A4910(P0: Integer; P1: Integer);
begin end;
procedure TV004CA538.sub_004CA538(A: TW004CA538_1; B: Integer);
begin A.dep_004A4910(dep_004CA154, B); end;
end.
