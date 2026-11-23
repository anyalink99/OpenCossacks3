unit GB004BE880;
interface
type
TV004BE880 = class(TObject) procedure sub_004BE880; end;
var dep_00902E4C: Byte;
var dep_00902E04: Byte;
var dep_00902E48: Integer;
implementation
procedure TV004BE880.sub_004BE880;
begin
  if dep_00902E48 = 0 then begin
dep_00902E48 := 1;
dep_00902E4C := dep_00902E04;
Exit;
end;
  dep_00902E48 := (dep_00902E48 + 1);
end;
end.
