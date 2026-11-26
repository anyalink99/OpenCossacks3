unit GB0079DEB0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class(TObject)
  function dep_0084B714(const A, B: TVec3; L: Single; var O: TVec3; var C: TVec3): Boolean;
end;
TX = class(TObject)
  function sub_0079DEB0(P: TP; const V: TVec3; const S1, S2: TVec3; var O: TVec3): Boolean;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3264(const A: TVec3): Single;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TP.dep_0084B714(const A, B: TVec3; L: Single; var O: TVec3; var C: TVec3): Boolean; begin Result := False; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3264(const A: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TX.sub_0079DEB0(P: TP; const V: TVec3; const S1, S2: TVec3; var O: TVec3): Boolean;
var L: Single; A, B, C: TVec3;
begin
  L := dep_004A3264(dep_004A2504(S1, V));
  if 1E-5 < L then
    L := Sqrt(L)
  else
  begin
    Result := False;
    O := V;
    Exit;
  end;
  A := V;
  B := S2;
  Result := P.dep_0084B714(A, B, L, O, C) <> False;
  if not Result then
    O := dep_004A2338(V, dep_004A368C(S2, L));
end;
end.
