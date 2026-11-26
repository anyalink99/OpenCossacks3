unit GB004CFFA4;
{$W+}
interface
type
TMat = array[0..15] of Single;
procedure dep_004AFBBC(Id: Integer; var M: TMat); stdcall;
procedure dep_004A405C(const A, B: TMat; var R: TMat);
procedure sub_004CFFA4(var R: TMat);
implementation
procedure dep_004AFBBC(Id: Integer; var M: TMat); stdcall; begin end;
procedure dep_004A405C(const A, B: TMat; var R: TMat); begin end;
procedure sub_004CFFA4(var R: TMat);
var M1, M2: TMat;
begin
  dep_004AFBBC($BA7, M1);
  dep_004AFBBC($BA6, M2);
  dep_004A405C(M2, M1, R);
end;
end.
