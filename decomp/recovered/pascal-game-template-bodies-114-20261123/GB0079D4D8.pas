unit GB0079D4D8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
PVec3 = ^TVec3;
TC5C = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Byte; end;
TC34 = class(TObject) Pad0: array[0..$5C-5] of Byte; F5C: TC5C; end;
TC4 = class(TObject) Pad0: array[0..$34-5] of Byte; F34: TC34; end;
TC10 = class(TObject) F4: TC4; end;
TI14 = class(TObject) Pad0: array[0..$10-5] of Byte; F10: Integer; end;
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte; F14: TI14; Pad1: array[0..$54-$18-1] of Byte; F54: TVec3; Pad2: array[0..$70-$60-1] of Byte;
  F70: TVec3; Pad3: array[0..$E4-$7C-1] of Byte; FE4: Integer; FE8: TVec3;
  procedure dep_00791DE8;
  function dep_007B4FA4(B: Byte): TVec3;
  function dep_007B5D74(const A, B: TVec3; var C: TVec3): Boolean;
end;
TGrp = class(TObject)
  Pad0: array[0..$10-5] of Byte; F10: TC10; F14: Byte;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
end;
TPath = class(TObject) Pad0: array[0..3] of Byte; F8: Integer;
  procedure dep_004A95B4(I: Integer);
  function dep_004A9D98(I: Integer): TVec3;
end;
TFC = class(TObject) Pad0: array[0..$10-5] of Byte; F10, F18: TPt;
  function dep_0085DDF0: Boolean;
  procedure dep_0085F800(P: TPath);
end;
T384 = class(TObject) F4, F8: Integer; Pad0: array[0..$24-$C-1] of Byte; F24: TPath; end;
T38 = class(TObject) F4: T384; Pad0: array[0..3] of Byte; FC: TFC;
  function dep_0084A958(A, B: Integer): Boolean;
end;
TBase = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
end;
TXFormationLogicBase = class(TBase)
  Pad0: array[0..$10-5] of Byte; F10: TVec3; Pad1: array[0..$24-$1C-1] of Byte; F24: Boolean; Pad2: array[0..2] of Byte;
  F28: TVec3; F34: TGrp; F38: T38;
  function dep_0079DF90(const A, B: TVec3; C: TGrp): Single;
  function dep_0079D224(const V: TVec3): Boolean;
  function dep_0079DEB0(A: T38; var B: TVec3; const C, D: TVec3; var E: TVec3): Boolean;
  procedure V03; override;
end;
function dep_0050FBB4(V, L, H: Single): Boolean;
function dep_004A6AA0(X: Single): Integer;
procedure dep_004A21B4(var D: TVec3; var S: TVec3);
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
function dep_004A6530(X: Single): Single;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A35D4(var V: TVec3; F: Single);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A65BC(X: Single): Single;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3;
var
  dep_008FC308: PVec3;
  dep_008FC358: PVec3;
  dep_008FC834: PVec3;
implementation
procedure TItem.dep_00791DE8; begin end;
function TItem.dep_007B4FA4(B: Byte): TVec3; begin end;
function TItem.dep_007B5D74(const A, B: TVec3; var C: TVec3): Boolean; begin Result := False; end;
function TGrp.dep_0079AF6C: Integer; begin Result := 0; end;
function TGrp.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TPath.dep_004A95B4(I: Integer); begin end;
function TPath.dep_004A9D98(I: Integer): TVec3; begin end;
function TFC.dep_0085DDF0: Boolean; begin Result := False; end;
procedure TFC.dep_0085F800(P: TPath); begin end;
function T38.dep_0084A958(A, B: Integer): Boolean; begin Result := False; end;
procedure TBase.V00; begin end; procedure TBase.V01; begin end; procedure TBase.V02; begin end; procedure TBase.V03; begin end;
function TXFormationLogicBase.dep_0079DF90(const A, B: TVec3; C: TGrp): Single; begin Result := 0; end;
function TXFormationLogicBase.dep_0079D224(const V: TVec3): Boolean; begin Result := False; end;
function TXFormationLogicBase.dep_0079DEB0(A: T38; var B: TVec3; const C, D: TVec3; var E: TVec3): Boolean; begin Result := False; end;
function dep_0050FBB4(V, L, H: Single): Boolean; begin Result := False; end;
function dep_004A6AA0(X: Single): Integer; begin Result := 0; end;
procedure dep_004A21B4(var D: TVec3; var S: TVec3); begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3; begin end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
function dep_004A6530(X: Single): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A65BC(X: Single): Single; begin Result := 0; end;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3; begin end;
procedure TXFormationLogicBase.V03;
var Sum, Ang, HW, HH, Q, Dist: Single; P: TPt; W, H, Cnt: Integer; Dir, Cr, Ctr, N50, D, V68, V74: TVec3;
  I: Integer; It: TItem; Path: TPath;
begin
  W := F38.F4.F4;
  H := F38.F4.F8;
  HW := W / Sqrt(F34.F10.F4.F34.F5C.F14);
  HH := H / Sqrt(F34.F10.F4.F34.F5C.F14);
  if not dep_0050FBB4(F28.X, -HW / 2, HW / 2) then Exit;
  if not dep_0050FBB4(F28.Z, -HH / 2, HH / 2) then Exit;
  dep_004A6AA0(2 * F28.Z);
  dep_004A6AA0(2 * F28.X);
  dep_004A21B4(Ctr, dep_008FC308^);
  dep_004A21B4(Dir, dep_008FC308^);
  Sum := 0;
  Cnt := 0;
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    It := F34.dep_0079AF38(I);
    It.dep_00791DE8;
    It.FE4 := It.F14.F10;
    Ang := dep_004A6520(dep_004A67B8(dep_004A3528(dep_008FC358^, It.F70)));
    Cr := dep_004A2A60(It.F70, dep_008FC358^);
    if Cr.Y >= 0 then Ang := 360 - Ang;
    Sum := Sum + Ang;
    It.FE8 := It.dep_007B4FA4(F34.F14);
    dep_004A23F8(Ctr, It.FE8);
    dep_004A23F8(Dir, It.F54);
    Inc(Cnt);
  end;
  Sum := Sum / Cnt;
  dep_004A6530(Sum);
  dep_004A328C(Dir);
  dep_004A35D4(Ctr, 1 / Cnt);
  D := dep_004A2504(F28, Ctr);
  D.Y := 0;
  if dep_004A31FC(D) < 1E-6 then D := dep_008FC834^;
  N50 := dep_004A3308(dep_004A2504(F28, Ctr));
  Q := dep_0079DF90(Ctr, D, F34);
  if not dep_0079D224(F28) then begin
    F10 := dep_004A3308(D);
    Exit;
  end;
  if not dep_0079D224(Ctr) then begin
    F10 := dep_004A3308(D);
    Exit;
  end;
  if dep_0079DEB0(F38, Ctr, F28, N50, V74) then begin
    P.X := dep_004A6AA0(2 * Ctr.X) + W div 2;
    P.Y := dep_004A6AA0(2 * Ctr.Z) + H div 2;
    F38.FC.F10 := P;
    P.X := dep_004A6AA0(2 * F28.X) + W div 2;
    P.Y := dep_004A6AA0(2 * F28.Z) + H div 2;
    F38.FC.F18 := P;
    if F38.dep_0084A958(F38.FC.F10.X, F38.FC.F10.Y) and F38.dep_0084A958(F38.FC.F18.X, F38.FC.F18.Y) then begin
      if F38.FC.dep_0085DDF0 then begin
        Path := F38.F4.F24;
        Path.dep_004A95B4(0);
        F38.FC.dep_0085F800(Path);
        I := Path.F8 - 2;
        while I > 0 do begin
          if F34.dep_0079AF38(0).dep_007B5D74(Path.dep_004A9D98(Path.F8 - 1), Path.dep_004A9D98(I - 1), V68) then Break;
          Dec(I);
        end;
        D := dep_004A2504(Path.dep_004A9D98(Path.F8 - 1), Path.dep_004A9D98(I));
      end else begin
        if dep_004A31FC(D) > 1E-6 then F10 := dep_004A3308(D) else F10 := dep_008FC834^;
        Exit;
      end;
    end else begin
      if dep_004A31FC(D) > 1E-6 then F10 := dep_004A3308(D) else F10 := dep_008FC834^;
      Exit;
    end;
  end;
  if dep_004A31FC(D) < 1E-5 then begin
    F10 := dep_008FC834^;
    Exit;
  end;
  Dist := dep_004A31FC(dep_004A2504(F28, Ctr));
  dep_004A328C(D);
  Ang := dep_004A6520(dep_004A67B8(dep_004A3528(dep_008FC358^, D)));
  Cr := dep_004A2A60(D, dep_008FC358^);
  if Cr.Y >= 0 then Ang := 360 - Ang;
  F24 := Abs(dep_004A65BC(Sum - Ang)) > 90;
  if Dist > Q then begin
    F10 := D;
    Exit;
  end;
  F10 := Dir;
  if F24 then dep_004A35D4(F10, -1);
  F10 := dep_004A27D0(D, F10, Dist / Q, 1 - Dist / Q);
  dep_004A328C(F10);
end;
end.
