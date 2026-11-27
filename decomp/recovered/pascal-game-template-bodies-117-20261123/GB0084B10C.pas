unit GB0084B10C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TV2 = record X, Y: Single; end;
TPt = packed record X, Y: Integer; end;
TMap = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad: array[$C..$1B] of Byte;
  F1C: Integer;
  function dep_007D9374(const V: TVec3): TPt;
  function dep_007D7CA8(Y, X: Integer): Boolean;
  function dep_007D9440(const P: TPt): TVec3;
end;
TX = class(TObject)
  F4: TMap;
  function dep_0084A958(X, Y: Integer): Boolean;
  function sub_0084B10C(const P1, Dir: TVec3; R: Single; var A, B: TVec3): Byte;
end;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_0050FCA0(var V: TV2; S: Single);
function dep_004A6A5C(S: Single): Integer;
function dep_0050E43C(var X, Z: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
function dep_004A3988(const A, B: TVec3): Single;
function dep_0084B0DC(S: Single): Single;
implementation
function TMap.dep_007D9374(const V: TVec3): TPt; begin end;
function TMap.dep_007D7CA8(Y, X: Integer): Boolean; begin Result := False; end;
function TMap.dep_007D9440(const P: TPt): TVec3; begin end;
function TX.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_0050FCA0(var V: TV2; S: Single); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050E43C(var X, Z: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean; begin Result := False; end;
function dep_004A3988(const A, B: TVec3): Single; begin Result := 0; end;
function dep_0084B0DC(S: Single): Single; begin Result := 0; end;
function TX.sub_0084B10C(const P1, Dir: TVec3; R: Single; var A, B: TVec3): Byte;
var
  Pt, Pt2: TPt;
  V24, V2C, V34, V3C, V44, V4C, V54, V5C, V64: TV2;
  F68, F6C: Single;
  B6D, B6E: Boolean;
  F74, F78: Single;
  W, H, CS: Integer;
  M: TMap;
  J: Integer;
  V94, VA0, VAC, VB8, VC4: TVec3;
begin
  Result := 0;
  with F4 do begin W := F4; H := F8; end;
  V94 := dep_004A2338(P1, dep_004A368C(Dir, R));
  VAC := P1;
  A := P1;
  B := P1;
  VC4 := dep_004A368C(Dir, 0.05);
  F74 := dep_0084B0DC(Dir.X);
  F78 := dep_0084B0DC(Dir.Z);
  V3C.X := -F74 * 0.25;
  V3C.Y := 0.25 * F78;
  V44.X := 0.25 * F74;
  V44.Y := 0.25 * F78;
  V4C.X := 0.25 * F74;
  V4C.Y := -F78 * 0.25;
  CS := F4.F1C;
  B6E := False;
  V54 := V3C;
  V5C := V44;
  V64 := V4C;
  dep_0050FCA0(V54, CS);
  dep_0050FCA0(V5C, CS);
  dep_0050FCA0(V64, CS);
  F6C := R * R;
  CS := F4.F1C;
  while True do begin
    VA0 := VAC;
    F68 := 2 * VAC.X;
    if Abs(dep_004A6A5C(F68) - F68) < 1E-6 then
      if Dir.X < 0 then VA0.X := VA0.X - 0.05 else VA0.X := VA0.X + 0.05;
    F68 := 2 * VAC.Z;
    if Abs(dep_004A6A5C(F68) - F68) < 1E-6 then
      if Dir.Z < 0 then VA0.Z := VA0.Z - 0.05 else VA0.Z := VA0.Z + 0.05;
    Pt := F4.dep_007D9374(VA0);
    J := Pt.Y;
    if (J >= H) or (J < 0) or (Pt.X >= W) or (Pt.X < 0) then begin Result := 1; Break; end;
    if not dep_0084A958(Pt.X, J) then begin Result := 2; B6E := True; end
    else if B6E then Break;
    M := F4;
    if not M.dep_007D7CA8(J, Pt.X) then begin
      Pt2.X := (Pt.X div CS) * CS + CS div 2;
      Pt2.Y := (J div CS) * CS + CS div 2;
      VB8 := M.dep_007D9440(Pt2);
      VB8.X := VB8.X - 0.25;
      VB8.Z := VB8.Z - 0.25;
      V24.X := VB8.X + V54.X; V24.Y := VB8.Z + V54.Y;
      V2C.X := VB8.X + V5C.X; V2C.Y := VB8.Z + V5C.Y;
      V34.X := VB8.X + V64.X; V34.Y := VB8.Z + V64.Y;
    end else begin
      VB8 := M.dep_007D9440(Pt);
      V24.X := VB8.X + V3C.X; V24.Y := VB8.Z + V3C.Y;
      V2C.X := VB8.X + V44.X; V2C.Y := VB8.Z + V44.Y;
      V34.X := VB8.X + V4C.X; V34.Y := VB8.Z + V4C.Y;
    end;
    if not B6E then A := B;
    B6D := not dep_0050E43C(B.X, B.Z, V24.X, V24.Y, V2C.X, V2C.Y, P1.X, P1.Z, V94.X, V94.Z);
    if dep_0050E43C(VA0.X, VA0.Z, V2C.X, V2C.Y, V34.X, V34.Y, P1.X, P1.Z, V94.X, V94.Z) then
      if B6D or (dep_004A3988(VA0, P1) < dep_004A3988(B, P1)) then B := VA0;
    if Result = 1 then Break;
    if dep_004A3988(B, P1) >= F6C then Break;
    VAC := dep_004A2338(B, VC4);
  end;
end;
end.
