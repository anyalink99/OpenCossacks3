unit GB004BE8A8;
interface
type
TG = class(TObject)
  procedure dep_004BED68(A: Integer);
end;
var dep_00902E54: TG;
dep_00902E48: Integer;
dep_00902E4C: Byte;
dep_00902E04: Byte;
procedure dep_004BEA50;
procedure dep_004BEB0C;
procedure dep_004BEC98;
procedure dep_004BEBC8;
function dep_00406B7C(P: TObject): Integer;
procedure sub_004BE8A8;
implementation
procedure TG.dep_004BED68(A: Integer); begin end;
procedure dep_004BEA50; begin end;
procedure dep_004BEB0C; begin end;
procedure dep_004BEC98; begin end;
procedure dep_004BEBC8; begin end;
function dep_00406B7C(P: TObject): Integer; begin Result := 0; end;
procedure sub_004BE8A8;
begin
  Dec(dep_00902E48);
  if (dep_00902E48 = 0) and (dep_00902E4C <> dep_00902E04) then
  case dep_00902E4C of
    1: dep_004BEA50;
    2: dep_004BEB0C;
    3: dep_004BEC98;
    4: dep_004BEBC8;
    5: dep_00902E54.dep_004BED68(dep_00406B7C(dep_00902E54));
  end;
end;
end.
