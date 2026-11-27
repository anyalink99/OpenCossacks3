unit GB004BE924b;
interface
type
TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond, mtcmArbitrary);
var dep_00902E04: TMapTexCoordMode;
var dep_00902E50: array of TMapTexCoordMode;
procedure sub_004BE924;
implementation
procedure sub_004BE924;
var N: Integer;
begin
  N := Length(dep_00902E50);
  SetLength(dep_00902E50, N + 1);
  dep_00902E50[N] := dep_00902E04;
end;
end.
