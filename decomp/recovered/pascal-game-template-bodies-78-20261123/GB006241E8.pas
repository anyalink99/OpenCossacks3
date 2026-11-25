unit GB006241E8;
interface
type
TVec3 = array[0..2] of Single;
TO44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TOW = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
end;
TV006241E8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: Single;
  Pad2: array[0..$28-$20-1] of Byte;
  F28: TVec3;
  Pad3: array[0..$3C-$34-1] of Byte;
  F3C: Single;
  Pad4: array[0..$50-$40-1] of Byte;
  F50: Single;
  F54: Single;
  Pad5: array[0..$5C-$58-1] of Byte;
  F5C: TVec3;
  function dep_004CC5C8: TOW;
  function sub_006241E8: Boolean;
end;
var dep_008FC6BC: Pointer;
function dep_004A2504(const V1, V2: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A3214(const V: TVec3): Single;
function dep_004A3528(const V1, V2: TVec3): Single;
function dep_00510BBC(P: Pointer; const V: TVec3): Single;
function dep_004A64B8(X: Extended): Single;
function dep_005103E0(const V1, V2: TVec3): Single;
function dep_004A6924(X: Single): Single;
implementation
function TO44.dep_00890D28: TVec3; begin end;
function TV006241E8.dep_004CC5C8: TOW; begin Result := nil; end;
function dep_004A2504(const V1, V2: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_004A3214(const V: TVec3): Single; begin Result := 0; end;
function dep_004A3528(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_00510BBC(P: Pointer; const V: TVec3): Single; begin Result := 0; end;
function dep_004A64B8(X: Extended): Single; begin Result := 0; end;
function dep_005103E0(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_004A6924(X: Single): Single; begin Result := 0; end;
function TV006241E8.sub_006241E8: Boolean;
var S, A, Dist, H1, H2: Single; P, Q, D: TVec3;
begin
  Result := False;
  P := dep_004CC5C8.F44.dep_00890D28;
  D := dep_004A2504(F5C, P);
  D[1] := 0;
  if dep_004A31FC(D) > 0 then
    if dep_004A3214(F28) > 0 then
    begin
      Q := F28;
      Q[1] := 0;
      if Abs(dep_004A3528(D, Q) - 1) < 1E-6 then
      begin
        A := dep_00510BBC(dep_008FC6BC, F28);
        A := dep_004A64B8(90 - A);
        Dist := dep_005103E0(P, F5C);
        H1 := P[1];
        H2 := F5C[1];
        if F3C > 0 then
          if (H2 - H1) / Dist < dep_004A6924(A) then
          begin
            S := Sqrt((dep_004A6924(A) * Dist + (H1 - H2)) * (2 / F3C));
            FC := Dist / (Cos(A) * S);
            F50 := Cos(A) * FC;
            F14 := Sin(A) * FC;
            F10 := 0;
            F54 := 0;
            F1C := 0;
            Result := True;
          end;
      end;
    end;
end;
end.
