unit GB004BE960;
interface
type
TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond, mtcmArbitrary);
var
  dep_00902E50: array of TMapTexCoordMode;
  dep_00902E54: array of Integer;
procedure dep_004BEA50;
procedure dep_004BEB0C;
procedure dep_004BEC98;
procedure dep_004BEBC8;
procedure dep_004BED68(const A: array of Integer);
procedure sub_004BE960;
implementation
procedure dep_004BEA50; begin end;
procedure dep_004BEB0C; begin end;
procedure dep_004BEC98; begin end;
procedure dep_004BEBC8; begin end;
procedure dep_004BED68(const A: array of Integer); begin end;
procedure sub_004BE960;
var N: Integer;
begin
  N := Length(dep_00902E50) - 1;
  case dep_00902E50[N] of
    mtcmNull: dep_004BEA50;
    mtcmMain: dep_004BEB0C;
    mtcmDual: dep_004BEC98;
    mtcmSecond: dep_004BEBC8;
    mtcmArbitrary: dep_004BED68(dep_00902E54);
  end;
  SetLength(dep_00902E50, N);
end;
end.
