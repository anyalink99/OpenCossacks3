unit GB00829BC4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVA = array[0..0] of TVec3;
PVA = ^TVA;
TL = class(TObject)
  procedure dep_00424BA4(const V: TVec3);
end;
procedure sub_00829BC4(A: Byte; var P1, P2: TVA; I, J: Integer; var L1, L2: TL);
function dep_0050FD4C(A: TVec3; const B: TVec3): Boolean;
function dep_004A2504(A: TVec3; const B: TVec3; X, Y: Single): TVec3;
function dep_004A27D0(const A, B: TVec3): TVec3;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_008298B0(A: Byte; var P1, P2: TVA; const X, Y: TVec3): Boolean;
implementation
procedure TL.dep_00424BA4(const V: TVec3); begin end;
function dep_0050FD4C(A: TVec3; const B: TVec3): Boolean; begin Result := False; end;
function dep_004A2504(A: TVec3; const B: TVec3; X, Y: Single): TVec3; begin end;
function dep_004A27D0(const A, B: TVec3): TVec3; begin end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_008298B0(A: Byte; var P1, P2: TVA; const X, Y: TVec3): Boolean; begin Result := False; end;
procedure sub_00829BC4(A: Byte; var P1, P2: TVA; I, J: Integer; var L1, L2: TL);
var N: Integer; V1, V2: TVec3;
begin
  N := 0;
  if dep_0050FD4C(P1[I], P1[J]) then begin
    dep_004A21B4(V1, dep_004A27D0(P1[I], dep_004A2504(P2[I], P2[J], 1.0, 0.003)));
    dep_004A21B4(V2, dep_004A27D0(P1[I], dep_004A2504(P2[I], P2[J], 1.0, -0.003)));
    if dep_008298B0(A, P1, P2, V1, V2) then begin
      L1.dep_00424BA4(V1);
      L2.dep_00424BA4(V2);
      Inc(N);
    end;
  end else if dep_008298B0(A, P1, P2, P1[I], P1[J]) then begin
    L1.dep_00424BA4(P1[I]);
    L2.dep_00424BA4(P1[J]);
    Inc(N);
  end;
  if not dep_0050FD4C(P1[I], P2[J]) then
    if dep_008298B0(A, P1, P2, P1[I], P2[J]) then begin
      L1.dep_00424BA4(P1[I]);
      L2.dep_00424BA4(P2[J]);
      Inc(N);
    end;
  if not dep_0050FD4C(P2[I], P1[J]) then
    if dep_008298B0(A, P1, P2, P2[I], P1[J]) then begin
      L1.dep_00424BA4(P2[I]);
      L2.dep_00424BA4(P1[J]);
      Inc(N);
    end;
  if dep_0050FD4C(P2[I], P2[J]) then begin
    dep_004A21B4(V1, dep_004A27D0(P2[I], dep_004A2504(P2[I], P2[J], 1.0, 0.003)));
    dep_004A21B4(V2, dep_004A27D0(P2[I], dep_004A2504(P2[I], P2[J], 1.0, -0.003)));
    if dep_008298B0(A, P2, P2, V1, V2) then begin
      L1.dep_00424BA4(V1);
      L2.dep_00424BA4(V2);
      Inc(N);
    end;
  end else if dep_008298B0(A, P1, P2, P2[I], P2[J]) then begin
    L1.dep_00424BA4(P2[I]);
    L2.dep_00424BA4(P2[J]);
    Inc(N);
  end;
  if N = 0 then begin
    L1.dep_00424BA4(P1[I]);
    L2.dep_00424BA4(P1[J]);
    L1.dep_00424BA4(P1[I]);
    L2.dep_00424BA4(P2[J]);
    L1.dep_00424BA4(P2[I]);
    L2.dep_00424BA4(P1[J]);
    L1.dep_00424BA4(P2[I]);
    L2.dep_00424BA4(P2[J]);
  end;
end;
end.
