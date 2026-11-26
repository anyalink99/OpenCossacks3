unit GB004D027C;
interface
type
TX = class;
TMat = array[0..15] of Single;
TMO = object
  M: TMat;
  procedure dep_004A405C(A: TMat; X: TX);
end;
TX = class(TObject)
  procedure sub_004D027C;
end;
procedure dep_004AFBBC(N: Integer; var M); stdcall;
implementation
procedure dep_004AFBBC(N: Integer; var M); begin end;
procedure TMO.dep_004A405C(A: TMat; X: TX); begin end;
procedure TX.sub_004D027C;
var P: TMat; M: TMO; PA: Pointer absolute P;
begin
  dep_004AFBBC($BA7, P);
  dep_004AFBBC($BA6, M);
  M.dep_004A405C(P, Self);
end;
end.
