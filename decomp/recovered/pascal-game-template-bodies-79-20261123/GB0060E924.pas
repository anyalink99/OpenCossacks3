unit GB0060E924;
interface
type
TAff = record X, Y, Z: Single; end;
function dep_004A2144(X, Y, Z: Single): TAff;
procedure dep_004A2504(const V1, V2: TAff; var R: TAff);
function dep_004A3308(const V: TAff): TAff;
function dep_004A3528(const V1, V2: TAff): Single;
function dep_004A67B8(X: Single): Single;
procedure dep_004A2A60(const V1, V2: TAff; var R: TAff);
function dep_004A6520(X: Single): Single;
function M0060E924(P1, P2, P3, P4, P5, P6, P7, P8, P9: Single): Single; stdcall;
implementation
function dep_004A2144(X, Y, Z: Single): TAff; begin end;
procedure dep_004A2504(const V1, V2: TAff; var R: TAff); begin end;
function dep_004A3308(const V: TAff): TAff; begin end;
function dep_004A3528(const V1, V2: TAff): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
procedure dep_004A2A60(const V1, V2: TAff; var R: TAff); begin end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function M0060E924(P1, P2, P3, P4, P5, P6, P7, P8, P9: Single): Single; stdcall;
var A, B, D, C, T: TAff;
begin
  C := dep_004A2144(P7, P8, P9);
  A := dep_004A2144(P1, P2, P3);
  B := dep_004A2144(P4, P5, P6);
  dep_004A2504(B, A, D);
  T := dep_004A3308(D);
  D := T;
  Result := dep_004A67B8(dep_004A3528(C, D));
  dep_004A2A60(C, D, T);
  if T.Y < 0 then
    Result := 2 * Pi - Result;
  Result := dep_004A6520(Result);
end;
end.
