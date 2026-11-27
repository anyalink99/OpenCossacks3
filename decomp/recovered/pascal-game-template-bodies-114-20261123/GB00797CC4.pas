unit GB00797CC4;
interface
{$G+}
uses GC00797CC4;
type
TPt = record X, Y: Integer; end;
TPts = array[0..3] of TVec;
TFC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TPt;
  F18: TPt;
  procedure dep_0085C838(A, B, C, D: Integer);
  function dep_0085DDF0: Boolean;
  procedure dep_0085F800(P: TObject);
  function dep_0085C8D4(L: TObject; It: TObject; A, B, C: Integer): Boolean;
  procedure dep_0085DB28(const P: TPts; var A, B, C, D: Integer);
  procedure dep_0085D598(A, B: Integer; var C: Integer; D, E: Integer; var F, G: Integer; L: TObject; It: TObject; I: Integer; var H, J, K, M: Integer);
end;
TPath = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004A95B4(A: Integer);
  function dep_004A9D98(I: Integer): TVec;
end;
TM4 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: TPath;
  Pad1: array[0..$50-$28-1] of Byte;
  F50: Boolean;
end;
TMap = class(TObject)
  F4: TM4;
  Pad0: array[0..3] of Byte;
  FC: TFC;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure dep_0084DBF4(X: TObject);
  function dep_0084A958(X, Y: Integer): Boolean;
end;
TO14 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TMap2 = class(TMap)
end;
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TO14;
  Pad1: array[0..$48-$18-1] of Byte;
  F48: TVec;
  Pad2: array[0..$DC-$54-1] of Byte;
  FDC: Single;
  Pad3: array[0..3] of Byte;
  FE4: Integer;
  FE8: TVec;
  FF4: Single;
  FF8: TVec;
  F104: Byte;
  Pad4: array[0..$10C-$105-1] of Byte;
  F10C: TMap2;
  Pad5: array[0..$150-$110-1] of Byte;
  F150: Boolean;
  Pad6: array[0..$1A0-$151-1] of Byte;
  F1A0: Boolean;
  procedure dep_00791DE8;
  procedure dep_007B3C28;
  function dep_007B5050(B: Byte): TVec;
  function dep_007B4FE8(B: Byte): TVec;
  function dep_007B4F58(B: Byte): TVec;
  function dep_007B4FA4(B: Byte): TVec;
  function dep_00791F04(A: Integer): Single;
  function dep_00791F28: Single;
  function dep_007B4F3C: TVec;
  function dep_007B5D74(const A, B: TVec; var C: TVec): Boolean;
  function dep_007B1F4C: Integer;
end;
TQ5C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
end;
TQ34 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ5C;
end;
TQ50 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$28-$1D-1] of Byte;
  F28: TVec;
  procedure v0; virtual;
  procedure v4(L: TObject); virtual;
end;
TQ4 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ34;
  Pad1: array[0..$50-$38-1] of Byte;
  F50: TQ50;
end;
TQ10 = class(TObject)
  F4: TQ4;
  function dep_0078E2D4: TObject;
end;
TItems = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  Pad1: array[0..$10-9-1] of Byte;
  F10: TQ10;
  F14: Byte;
  Pad2: array[0..$30-$15-1] of Byte;
  F30: Boolean;
  Pad3: array[0..2] of Byte;
  F34: TVec;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure Delete(I: Integer); virtual;
end;
TL00797CC4 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec;
  Pad1: array[0..$28-$1C-1] of Byte;
  F28: TVec;
  F34: TItems;
  F38: TMap;
  function dep_00797B6C: Boolean;
  function dep_0079DF90(const A, B: TVec; L: TItems): Single;
  function dep_0079D224(const V: TVec): Boolean;
  function dep_0079DEB0(M: TMap; var A: TVec; const B, C: TVec; var D: TVec): Boolean;
  procedure sub_00797CC4(L: TItems);
  property Map: TMap read F38;
end;
function dep_004A6A5C(S: Single): Integer;
function dep_0050FBB4(A, B, C: Single): Boolean;
procedure dep_004A21B4(var D: TVec; const S: TVec);
function dep_004A368C(const A: TVec; S: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A2504(const A, B: TVec): TVec;
procedure dep_004A23F8(var A: TVec; const B: TVec);
procedure dep_004A328C(var V: TVec);
function dep_004A3528(const A, B: TVec): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A6520(S: Single): Single;
function dep_004A2A60(const A, B: TVec): TVec;
procedure dep_004A35D4(var V: TVec; S: Single);
function dep_004A31FC(const A: TVec): Single;
function dep_004A3308(const A: TVec): TVec;
function dep_004A6AA0(S: Single): Integer;
function dep_004A65BC(S: Single): Single;
function dep_004A3C30(const A: TVec; S: Single): TVec;
function dep_004A64B8(X: Extended): Single;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; A: Single);
function dep_004A27D0(const A, B: TVec; S, T: Single): TVec;
function dep_004A2188(X, Y, Z: Single): TVec;
function dep_004A59E8(const A, B, C: TVec): Single;
function dep_004A597C(const A, B, C: TVec): TVec;
implementation
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050FBB4(A, B, C: Single): Boolean; begin Result := False; end;
procedure dep_004A21B4(var D: TVec; const S: TVec); begin end;
function dep_004A368C(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result.X := 0; end;
procedure dep_004A23F8(var A: TVec; const B: TVec); begin end;
procedure dep_004A328C(var V: TVec); begin end;
function dep_004A3528(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A6520(S: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec): TVec; begin Result.X := 0; end;
procedure dep_004A35D4(var V: TVec; S: Single); begin end;
function dep_004A31FC(const A: TVec): Single; begin Result := 0; end;
function dep_004A3308(const A: TVec): TVec; begin Result.X := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_004A65BC(S: Single): Single; begin Result := 0; end;
function dep_004A3C30(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_004A64B8(X: Extended): Single; begin Result := 0; end;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; A: Single); begin end;
function dep_004A27D0(const A, B: TVec; S, T: Single): TVec; begin Result.X := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec; begin Result.X := 0; end;
function dep_004A59E8(const A, B, C: TVec): Single; begin Result := 0; end;
function dep_004A597C(const A, B, C: TVec): TVec; begin Result.X := 0; end;
procedure TFC.dep_0085C838(A, B, C, D: Integer); begin end;
function TFC.dep_0085DDF0: Boolean; begin Result := False; end;
procedure TFC.dep_0085F800(P: TObject); begin end;
function TFC.dep_0085C8D4(L: TObject; It: TObject; A, B, C: Integer): Boolean; begin Result := False; end;
procedure TFC.dep_0085DB28(const P: TPts; var A, B, C, D: Integer); begin end;
procedure TFC.dep_0085D598(A, B: Integer; var C: Integer; D, E: Integer; var F, G: Integer; L: TObject; It: TObject; I: Integer; var H, J, K, M: Integer); begin end;
procedure TPath.dep_004A95B4(A: Integer); begin end;
function TPath.dep_004A9D98(I: Integer): TVec; begin Result.X := 0; end;
procedure TMap.dep_0084DBF4(X: TObject); begin end;
function TMap.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
procedure TItem.dep_00791DE8; begin end;
procedure TItem.dep_007B3C28; begin end;
function TItem.dep_007B5050(B: Byte): TVec; begin Result.X := 0; end;
function TItem.dep_007B4FE8(B: Byte): TVec; begin Result.X := 0; end;
function TItem.dep_007B4F58(B: Byte): TVec; begin Result.X := 0; end;
function TItem.dep_007B4FA4(B: Byte): TVec; begin Result.X := 0; end;
function TItem.dep_00791F04(A: Integer): Single; begin Result := 0; end;
function TItem.dep_00791F28: Single; begin Result := 0; end;
function TItem.dep_007B4F3C: TVec; begin Result.X := 0; end;
function TItem.dep_007B5D74(const A, B: TVec; var C: TVec): Boolean; begin Result := False; end;
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TQ50.v0; begin end;
procedure TQ50.v4(L: TObject); begin end;
function TQ10.dep_0078E2D4: TObject; begin Result := nil; end;
function TItems.dep_0079AF6C: Integer; begin Result := 0; end;
function TItems.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TItems.v0; begin end;
procedure TItems.v4; begin end;
procedure TItems.v8; begin end;
procedure TItems.vC; begin end;
procedure TItems.Delete(I: Integer); begin end;
function TL00797CC4.dep_00797B6C: Boolean; begin Result := False; end;
function TL00797CC4.dep_0079DF90(const A, B: TVec; L: TItems): Single; begin Result := 0; end;
function TL00797CC4.dep_0079D224(const V: TVec): Boolean; begin Result := False; end;
function TL00797CC4.dep_0079DEB0(M: TMap; var A: TVec; const B, C: TVec; var D: TVec): Boolean; begin Result := False; end;
procedure TL00797CC4.sub_00797CC4(L: TItems);
var
  V4, V8, VC: Integer;
  V10, V14, V18, V1C: Integer;
  V20, V24, V28, V2C: Integer;
  S30, S34, S38, S3C, S40, S44, S48, S4C, S50: Single;
  V54: TPt;
  B5C: Boolean;
  B5D: Byte;
  V60, V6C, V78, V84, V90, V9C: TVec;
  VA8: TVec;
  Gap: array[0..8] of Integer;
  VD8, VE4, VF0, VFC, V108: TVec;
  Pts: TPts;
  V144: TVec;
  I, N, X: Integer;
  It: TItem;
  Path: TPath;
  Z: Integer;
  O: TQ4;
begin
  for I := 0 to L.dep_0079AF6C - 1 do begin
    L.dep_0079AF38(I).F150 := True;
    L.dep_0079AF38(I).F104 := L.F14;
    L.dep_0079AF38(I).F1A0 := False;
  end;
  F34 := L;
  F34.F8 := False;
  if dep_00797B6C then begin
    O := L.F10.F4;
    O := O; O := O; O := O; O := O;
    with O.F50 do begin
      F28 := Self.F28;
      B5D := F1C;
      F1C := 0;
      v4(L);
    end;
    O.F50.F1C := B5D;
    Exit;
  end;
  if (F38.F4 = nil) or F38.F4.F50 then begin
    F38.dep_0084DBF4(L.F10.dep_0078E2D4);
    V18 := F38.F4.F4;
    V1C := F38.F4.F8;
    F38.FC.dep_0085C838(0, 0, V1C, V18);
    F38.F4.F50 := False;
  end;
  N := dep_004A6A5C(Sqrt(L.F10.F4.F34.F5C.F14));
  V18 := F38.F4.F4;
  V1C := F38.F4.F8;
  X := V18 div N;
  I := V1C div N;
  V20 := $7FFFFFFF;
  V24 := $7FFFFFFF;
  V28 := -$7FFFFFFF;
  V2C := -$7FFFFFFF;
  if not dep_0050FBB4(F28.X, (-X) / 2, X / 2) then Exit;
  if not dep_0050FBB4(F28.Z, (-I) / 2, I / 2) then Exit;
  for I := F34.dep_0079AF6C - 1 downto 0 do begin
    It := F34.dep_0079AF38(I);
    if It.dep_007B1F4C <= 0 then
      F34.Delete(I)
    else with It.F10C do begin
      Z := F14;
      if Z > Self.F38.F14 then Self.F38.F14 := Z;
    end;
  end;
  if F34.dep_0079AF6C < 1 then Exit;
  S44 := 1 / Sqrt(F34.F10.F4.F34.F5C.F14);
  dep_004A21B4(V60, dep_008F4A98);
  dep_004A21B4(V6C, dep_008F4A98);
  dep_004A21B4(V144, dep_008F4A98);
  dep_004A21B4(VE4, dep_008F4A98);
  dep_004A21B4(VD8, dep_008F4A98);
  dep_004A21B4(VF0, dep_008F4A98);
  VFC := dep_004A368C(dep_008F4A80, -1);
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    It := F34.dep_0079AF38(I);
    It.dep_00791DE8;
    It.FE4 := It.F14.F10;
    It.dep_007B3C28;
    VF0 := dep_004A2338(VF0, It.dep_007B5050(L.F14));
    VD8 := dep_004A2338(VD8, It.dep_007B4FE8(L.F14));
    It.FE8 := It.dep_007B4F58(F34.F14);
    dep_004A23F8(V60, It.dep_007B4F58(F34.F14));
    dep_004A23F8(V6C, It.dep_007B4FA4(F34.F14));
    dep_004A23F8(V144, It.F48);
  end;
  dep_004A328C(VD8);
  dep_004A328C(VF0);
  VE4 := VD8;
  S34 := dep_004A6520(dep_004A67B8(dep_004A3528(VFC, VD8)));
  VA8 := dep_004A2A60(VD8, VFC);
  if VA8.Y >= 0 then S34 := 360 - S34;
  dep_004A328C(VE4);
  dep_004A35D4(V60, 1 / F34.dep_0079AF6C);
  dep_004A35D4(V6C, 1 / F34.dep_0079AF6C);
  dep_004A35D4(V144, 1 / F34.dep_0079AF6C);
  V84 := dep_004A2504(F28, V6C);
  V84.Y := 0;
  if dep_004A31FC(V84) < 1E-6 then begin
    F10 := dep_008F4A68;
    Exit;
  end;
  V90 := dep_004A3308(dep_004A2504(F28, V6C));
  S3C := dep_0079DF90(V6C, V84, F34);
  if not dep_0079D224(F28) then begin
    F10 := dep_008F4A68;
    Exit;
  end;
  if not dep_0079D224(V6C) then begin
    F10 := dep_008F4A68;
    Exit;
  end;
  if not dep_0079D224(V144) then begin
    F10 := dep_008F4A68;
    Exit;
  end;
  V10 := dep_004A6AA0(2 * F28.Z) + V1C div 2;
  V14 := dep_004A6AA0(2 * F28.X) + V18 div 2;
  if dep_0079DEB0(F38, V144, F28, V90, V9C) then begin
    V54.X := dep_004A6AA0(2 * V144.X) + V18 div 2;
    V54.Y := dep_004A6AA0(2 * V144.Z) + V1C div 2;
    F38.FC.F10 := V54;
    V54.X := dep_004A6AA0(2 * F28.X) + V18 div 2;
    V54.Y := dep_004A6AA0(2 * F28.Z) + V1C div 2;
    F38.FC.F18 := V54;
    if not F38.dep_0084A958(F38.FC.F10.X, F38.FC.F10.Y) then Exit;
    if not F38.dep_0084A958(F38.FC.F18.X, F38.FC.F18.Y) then Exit;
    if not F38.FC.dep_0085DDF0 then Exit;
    Path := F38.F4.F24;
    Path.dep_004A95B4(0);
    F38.FC.dep_0085F800(Path);
    I := Path.F8 - 2;
    while I > 0 do begin
      if L.dep_0079AF38(0).dep_007B5D74(Path.dep_004A9D98(Path.F8 - 1), Path.dep_004A9D98(I - 1), V108) then Break;
      Dec(I);
    end;
    V84 := dep_004A2504(Path.dep_004A9D98(Path.F8 - 1), Path.dep_004A9D98(I));
  end;
  if dep_004A31FC(V84) < 1E-5 then begin
    F34.F8 := True;
    Exit;
  end;
  S50 := dep_004A31FC(dep_004A2504(F28, V6C));
  dep_004A328C(V84);
  S30 := dep_004A6520(dep_004A67B8(dep_004A3528(VFC, V84)));
  VA8 := dep_004A2A60(V84, VFC);
  if VA8.Y >= 0 then S30 := 360 - S30;
  B5C := Abs(dep_004A65BC(S34 - S30)) > 90;
  V4 := 1;
  if False then Gap[0] := 0;
  for I := 0 to F34.dep_0079AF6C - 1 do
    F34.dep_0079AF38(I).FDC := -1;
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    It := F34.dep_0079AF38(I);
    if L.F30 then begin
      V78 := L.F34;
      VD8 := It.dep_007B4FE8(L.F14);
      dep_004A328C(VD8);
      V84 := VD8;
      S30 := dep_004A6520(dep_004A67B8(dep_004A3528(VFC, V84)));
      VA8 := dep_004A2A60(V84, VFC);
      if VA8.Y >= 0 then S30 := 360 - S30;
      B5C := Abs(dep_004A65BC(S34 - S30)) > 90;
    end else
      V78 := dep_004A2504(It.dep_007B4F58(F34.F14), V60);
    if dep_004A31FC(V78) > 1E-6 then
      S40 := dep_004A6520(dep_004A67B8(dep_004A3528(VFC, V78)))
    else
      S40 := 0;
    VA8 := dep_004A2A60(V78, VFC);
    if VA8.Y >= 0 then S40 := 360 - S40;
    S40 := S34 - S40;
    if L.F30 then begin
      It.FF4 := S30;
      It.FF8 := dep_004A3C30(VD8, -Pi / 2);
    end else if S50 > S3C then begin
      VD8 := V84;
      It.FF4 := S30;
      It.FF8 := dep_004A3C30(VD8, -Pi / 2);
      dep_004A3A84(V78, dep_008F4A74, dep_004A64B8(S34 - S30));
      if B5C then
        dep_004A3A84(V78, dep_008F4A74, dep_004A64B8(-2 * S40));
    end else begin
      VD8 := VE4;
      if B5C then dep_004A35D4(VD8, -1);
      VD8 := dep_004A27D0(V84, VD8, S50 / S3C, 1 - S50 / S3C);
      dep_004A328C(VD8);
      It.FF8 := dep_004A3C30(VD8, -Pi / 2);
      S38 := dep_004A6520(dep_004A67B8(dep_004A3528(VFC, VD8)));
      VA8 := dep_004A2A60(VD8, VFC);
      if VA8.Y >= 0 then S38 := 360 - S38;
      It.FF4 := S38;
      if not B5C then
        dep_004A3A84(V78, dep_008F4A74, dep_004A64B8(S34 - S38))
      else
        dep_004A3A84(V78, dep_008F4A74, dep_004A64B8(S34 - S38));
      if B5C then
        dep_004A3A84(V78, dep_008F4A74, dep_004A64B8(-2 * S40));
    end;
    if L.F30 then
      It.FE8 := dep_004A2338(It.dep_007B4F58(F34.F14), V78)
    else
      It.FE8 := dep_004A2338(F28, V78);
    if not It.F10C.dep_0084A958(dep_004A6AA0(2 * It.FE8.X + V18 div 2), dep_004A6AA0(2 * It.FE8.Z + V1C div 2)) then Continue;
    if F38.FC.dep_0085C8D4(L, It, dep_004A6AA0(2 * It.FE8.Z + V1C div 2), dep_004A6AA0(2 * It.FE8.X + V18 div 2), I) then Continue;
    It.FDC := 0;
    S48 := It.dep_00791F04(0);
    S4C := It.dep_00791F28;
    Pts[0] := dep_004A2338(It.FE8, dep_004A368C(It.FF8, S48 / 2));
    Pts[1] := dep_004A2338(It.FE8, dep_004A368C(It.FF8, (-S48) / 2));
    Pts[2] := dep_004A2338(Pts[1], dep_004A368C(It.dep_007B4F3C, S4C));
    Pts[3] := dep_004A2338(Pts[2], dep_004A368C(It.FF8, S48));
    F38.FC.dep_0085DB28(Pts, V20, V24, V28, V2C);
  end;
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    if F34.dep_0079AF38(I).FDC = -1 then begin
      It := F34.dep_0079AF38(I);
      F38.FC.dep_0085D598(V10, V14, V4, 60, 2, V8, VC, L, It, I, V20, V24, V28, V2C);
      V78 := dep_004A2188((VC - V18 div 2) / 2 + S44 / 2, 0, (V8 - V1C div 2) / 2 + S44 / 2);
      if V8 = -1 then begin
        F38.FC.dep_0085C838(V20, V24, V28, V2C);
        Exit;
      end;
      It.FE8 := V78;
      S48 := It.dep_00791F04(0);
      S4C := It.dep_00791F28;
      Pts[0] := dep_004A2338(It.FE8, dep_004A368C(It.FF8, S48 / 2));
      Pts[1] := dep_004A2338(It.FE8, dep_004A368C(It.FF8, (-S48) / 2));
      Pts[2] := dep_004A2338(Pts[1], dep_004A368C(It.dep_007B4F3C, S4C));
      Pts[3] := dep_004A2338(Pts[2], dep_004A368C(It.FF8, S48));
      F38.FC.dep_0085DB28(Pts, V20, V24, V28, V2C);
    end;
  end;
  dep_004A3A84(VD8, dep_008F4A74, Pi / 2);
  for I := 0 to F34.dep_0079AF6C - 2 do
    if dep_004A59E8(F34.dep_0079AF38(I + 1).FE8, F34.dep_0079AF38(I).FE8, VD8) < 0.4 then begin
      V78 := dep_004A597C(F34.dep_0079AF38(I + 1).FE8, F34.dep_0079AF38(I).FE8, VD8);
      if F34.dep_0079AF38(I + 1).F10C.dep_0084A958(dep_004A6AA0(2 * V78.X + V18 div 2), dep_004A6AA0(2 * V78.Z + V1C div 2)) then
        F34.dep_0079AF38(I + 1).FE8 := V78;
    end;
  F34.F8 := True;
  F38.FC.dep_0085C838(V20, V24, V28, V2C);
  for I := 0 to F34.dep_0079AF6C - 1 do
    F34.dep_0079AF38(I).F104 := F34.F14;
end;
end.
