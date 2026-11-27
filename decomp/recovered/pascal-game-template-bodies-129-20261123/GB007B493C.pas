unit GB007B493C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TRc = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C, F40, F44, F48: Integer;
end;
TVRec = packed record Pad: array[0..$13] of Byte; F14: TRc; end; PVRec = ^TVRec;  TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TRc;
  Pad1: array[0..$48-$18-1] of Byte;
  F48, F54: TVec3;
  Pad2: array[0..$88-$60-1] of Byte;
  F88, F8C: Single;
  function M(P: TV): Boolean;
end;
procedure dep_004A3308(const A: TVec3; var B: TVec3);
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A368C(const V: TVec3; A: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
implementation
procedure dep_004A3308(const A: TVec3; var B: TVec3); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function TV.M(P: TV): Boolean;
var R: Boolean; HW, HH, S: Single; X1, X2, X3, X4, I: Integer; Flag: Boolean;
  Rv, Lv, D, P1, P2, N: TVec3; C: array[0..3] of TVec3;
begin
  R := False;
  with F14 do
  begin
    X1 := F3C; X2 := F40; X3 := F48; X4 := F44; X1 := X1; X2 := X2; X3 := X3;
  end;
  HW := (X1 + X2) / 2;
  HH := (X3 + X4) / 2;
  dep_004A3308(F54, D);
  dep_004A3308(dep_004A3C30(D, Pi / 2), Rv);
  dep_004A3308(dep_004A3C30(D, -Pi / 2), Lv);
  C[0] := dep_004A2338(dep_004A2338(F48, dep_004A368C(D, (HH + 1) * F8C)), dep_004A368C(Rv, (HW + 1) * F88));
  C[1] := dep_004A2338(dep_004A2338(F48, dep_004A368C(D, (HH + 1) * F8C)), dep_004A368C(Lv, (HW + 1) * F88));
  C[2] := dep_004A2338(dep_004A2504(F48, dep_004A368C(D, (HH + 1) * F8C)), dep_004A368C(Rv, (HW + 1) * F88));
  C[3] := dep_004A2338(dep_004A2504(F48, dep_004A368C(D, (HH + 1) * F8C)), dep_004A368C(Lv, (HW + 1) * F88));
  X1 := P.F14.F3C; X2 := TRc(Integer(P.F14) * 1).F40; X3 := PVRec(P)^.F14.F48; with TV(P).F14 do X4 := F44;
  HW := (X1 + X2) / 2;
  HH := (X3 + X4) / 2;
  dep_004A3308(P.F54, D);
  dep_004A3308(dep_004A3C30(D, Pi / 2), Rv);
  dep_004A3308(dep_004A3C30(D, -Pi / 2), Lv);
  P1 := dep_004A2338(dep_004A2338(P.F48, dep_004A368C(D, (HH + 1) * P.F8C)), dep_004A368C(Rv, (HW + 1) * P.F88));
  P2 := dep_004A2338(dep_004A2338(P.F48, dep_004A368C(D, (HH + 1) * P.F8C)), dep_004A368C(Lv, (HW + 1) * P.F88));
  N := dep_004A2A60(dep_004A2504(P1, C[0]), D);
  S := N.Y;
  Flag := False;
  for I := 0 to 3 do
  begin
    N := dep_004A2A60(dep_004A2504(P1, C[I]), D);
    if N.Y * S < 0 then begin Flag := True; Break; end;
    N := dep_004A2A60(dep_004A2504(P2, C[I]), D);
    if N.Y * S < 0 then begin Flag := True; Break; end;
  end;
  if Flag then
    for I := 0 to 3 do
      if dep_004A29D0(dep_004A2504(C[I], P1), D) > 0 then
      begin
        R := True;
        Break;
      end;
  Result := R;
end;
end.
