unit GB0079B3A4;
//sym=TS.sub_0079B3A4
interface
type
TVec3 = record X, Y, Z: Single; end;
TO1 = class(TObject)
  function dep_0084B714(const A, B: TVec3; D: Single; var Res: TVec3; var C: TVec3): Byte;
end;
TS = class(TObject)
  function sub_0079B3A4(O: TO1; const V1, V3, V2: TVec3; var Res: TVec3): Boolean;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3264(const A: TVec3): Single;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TO1.dep_0084B714(const A, B: TVec3; D: Single; var Res: TVec3; var C: TVec3): Byte; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3264(const A: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TS.sub_0079B3A4(O: TO1; const V1, V3, V2: TVec3; var Res: TVec3): Boolean;
var D: Single; A, B, C: TVec3; R: Byte;
begin
  D := dep_004A3264(dep_004A2504(V3, V1));
  if 1E-5 < D then D := Sqrt(D)
  else
  begin
    Result := False;
    Res := V1;
    Exit;
  end;
  A := V1;
  B := V2;
  R := O.dep_0084B714(A, B, D, Res, C);
  if R = 0 then
  begin
    Res := dep_004A2338(V1, dep_004A368C(V2, D));
    Result := True;
  end
  else if R = 2 then
  begin
    Res := dep_004A2338(V1, dep_004A368C(V2, dep_004A3910(A, C)));
    Result := True;
  end
  else
    Result := False;
end;
end.
