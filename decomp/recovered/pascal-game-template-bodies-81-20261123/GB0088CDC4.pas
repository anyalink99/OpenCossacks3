unit GB0088CDC4;
//SYM TX.sub_0088CDC4
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..3] of TVec4;
TP = class(TObject) procedure dep_004A9F74(const M: TMat); end;
TX = class(TObject)
  function dep_0088CCA0(var A: Integer; var L: Single): Boolean;
  procedure sub_0088CDC4(P1: TP; const P2: TVec4; A: Integer; B: Single);
end;
function dep_004A64E4(S: Single): Single;
function dep_004A3F34(const V: TVec4; S: Single): TMat;
implementation
procedure TP.dep_004A9F74(const M: TMat); begin end;
function TX.dep_0088CCA0(var A: Integer; var L: Single): Boolean; begin Result := False; end;
function dep_004A64E4(S: Single): Single; begin Result := 0; end;
function dep_004A3F34(const V: TVec4; S: Single): TMat; begin end;
procedure TX.sub_0088CDC4(P1: TP; const P2: TVec4; A: Integer; B: Single);
var L, T: Single; M: TMat; Ok: Boolean;
begin
  L := 0;
  Ok := dep_0088CCA0(A, L);
  L := L + B;
  if Ok or (L <> 0) then begin
    T := dep_004A64E4(L);
    M := dep_004A3F34(P2, T);
    P1.dep_004A9F74(M);
  end;
end;
end.
