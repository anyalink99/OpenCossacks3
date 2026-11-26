unit GB007CC6B8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  function dep_007CC45C: TVec3;
  function sub_007CC6B8(P: TX): Single;
end;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
implementation
function TX.dep_007CC45C: TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function TX.sub_007CC6B8(P: TX): Single;
var A, B: TVec3;
begin
  Result := 0;
  if P <> nil then begin
    A := dep_007CC45C;
    B := P.dep_007CC45C;
    Result := dep_004A6520(dep_004A67B8(dep_004A3528(A, B)));
  end;
end;
end.
