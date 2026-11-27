unit GB0082BC98;
interface
type
TVec3 = record X, Y, Z: Single; end;
PSingle = ^Single;
TR4 = class(TObject) F4: TVec3; end;
TE = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Cardinal;
  function dep_007D1E20: Integer;
  function dep_007D5A2C(K: Cardinal): TR4;
  procedure dep_007D23D8(const V: TVec3);
  procedure dep_007D23CC(B: Boolean);
  function dep_007D1CF8: Boolean;
end;
TA = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObject;
  Pad1: array[0..$CC-$48-1] of Byte;
  FCC: TE;
end;
TC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  Pad1: array[0..6] of Byte;
  F10: Single;
  Pad2: array[0..$B0-$14-1] of Byte;
  FB0: Boolean;
end;
TB = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObject;
  Pad1: array[0..$CC-$48-1] of Byte;
  FCC: TE;
  Pad2: array[0..$198-$D0-1] of Byte;
  F198: TC;
  function dep_007CC45C: TVec3;
end;
TX = class(TObject)
  F4: TA;
  Pad0: array[0..$10-8-1] of Byte;
  F10: Single;
  Pad1: array[0..$34-$14-1] of Byte;
  F34: Single;
  Pad2: array[0..3] of Byte;
  F3C: Boolean;
  Pad3: array[0..$48-$3D-1] of Byte;
  F48: TVec3;
  Pad4: array[0..$B0-$54-1] of Byte;
  FB0: Boolean;
  procedure sub_0082BC98(P: TB);
end;
var
  dep_008FC428: PSingle;
function dep_00890D28(O: TObject): TVec3;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A59E8(const A, B, C: TVec3): Single;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A27D0(const A, B: TVec3; S1, S2: Single): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A64E4(A: Single): Single;
implementation
function TE.dep_007D1E20: Integer; begin Result := 0; end;
function TE.dep_007D5A2C(K: Cardinal): TR4; begin Result := nil; end;
procedure TE.dep_007D23D8(const V: TVec3); begin end;
procedure TE.dep_007D23CC(B: Boolean); begin end;
function TE.dep_007D1CF8: Boolean; begin Result := False; end;
function TB.dep_007CC45C: TVec3; begin end;
function dep_00890D28(O: TObject): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A59E8(const A, B, C: TVec3): Single; begin Result := 0; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A27D0(const A, B: TVec3; S1, S2: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure TX.sub_0082BC98(P: TB);
var
  B: Boolean;
  S, S2: Single;
  V1, V2, V3, V4, V5, V6, V7, V8: TVec3;
  A: TA;
  C: TC;
  Q: TB;
begin
  A := F4;
  if not F3C and P.F198.F8 then Exit;
  if A.FCC.F44 < A.FCC.dep_007D1E20 then
  begin
    if dep_005103E0(dep_00890D28(A.F44), dep_00890D28(P.F44)) > dep_005103E0(dep_00890D28(A.F44), A.FCC.dep_007D5A2C(A.FCC.F44).F4) then Exit;
    C := P.F198;
    S := F10 + C.F10 + dep_008FC428^;
    V5 := dep_004A2504(A.FCC.dep_007D5A2C(A.FCC.F44).F4, dep_00890D28(A.F44));
    V5.Y := 0;
    dep_004A328C(V5);
    S2 := dep_004A59E8(dep_00890D28(P.F44), dep_00890D28(A.F44), V5);
    if S <= S2 then Exit;
    if P.FCC.dep_007D1CF8 and (dep_004A3528(F48, P.dep_007CC45C) >= 0) then Exit;
    if dep_004A3528(V5, dep_004A2504(dep_00890D28(P.F44), dep_00890D28(A.F44))) <= Cos(Pi / 4) then Exit;
    V3 := dep_00890D28(P.F44);
    V4.X := V5.Z;
    V4.Y := 0;
    V4.Z := -V5.X;
    if P.FCC.dep_007D1CF8 then
    begin
      V6 := dep_004A27D0(dep_00890D28(A.F44), V3, 0.5, 0.5);
      V7 := dep_004A2338(V6, dep_004A368C(V4, F10));
      V8 := dep_004A2504(V6, dep_004A368C(V4, F10));
      if dep_005103E0(V7, dep_00890D28(A.F44)) < dep_005103E0(V8, dep_00890D28(A.F44)) then
      begin
        B := True;
        V1 := V7;
      end
      else
      begin
        B := False;
        V1 := V8;
      end;
      V2 := dep_004A2504(V1, dep_00890D28(A.F44));
      if (dep_005103E0(dep_00890D28(A.F44), V1) > F10) and (Cos(dep_004A64E4(F34)) < dep_004A3528(F48, V2)) then
      begin
        A.FCC.dep_007D23D8(V1);
        A.FCC.dep_007D23CC(True);
        FB0 := True;
      end;
      V5 := dep_004A2504(P.FCC.dep_007D5A2C(P.FCC.F44).F4, V3);
      V5.Y := 0;
      dep_004A328C(V5);
      V4.X := V5.Z;
      V4.Y := 0;
      V4.Z := -V5.X;
      if B then V1 := dep_004A2338(V6, dep_004A368C(V4, C.F10))
      else V1 := dep_004A2504(V6, dep_004A368C(V4, C.F10));
      V5 := P.dep_007CC45C;
      V2 := dep_004A2504(V1, V3);
      if dep_005103E0(V3, V1) <= C.F10 then Exit;
      if Cos(dep_004A64E4(F34)) >= dep_004A3528(V5, V2) then Exit;
      Q := P;
      with Q.FCC do dep_007D23D8(V1);
      Q.FCC.dep_007D23CC(True);
      C.FB0 := True;
    end
    else
    begin
      V7 := dep_004A2338(V3, dep_004A368C(V4, S));
      V8 := dep_004A2504(V3, dep_004A368C(V4, S));
      if dep_005103E0(V7, dep_00890D28(A.F44)) < dep_005103E0(V8, dep_00890D28(A.F44)) then V1 := V7
      else V1 := V8;
      if dep_005103E0(V1, dep_00890D28(A.F44)) < dep_005103E0(A.FCC.dep_007D5A2C(A.FCC.F44).F4, dep_00890D28(A.F44)) then
      begin
        V2 := dep_004A2504(V1, dep_00890D28(A.F44));
        if Cos(dep_004A64E4(F34)) < dep_004A3528(F48, V2) then
        begin
          A.FCC.dep_007D23CC(True);
          A.FCC.dep_007D23D8(V1);
          FB0 := True;
        end
        else A.FCC.dep_007D23CC(False);
      end
      else A.FCC.dep_007D23CC(False);
    end;
  end;
end;
end.
