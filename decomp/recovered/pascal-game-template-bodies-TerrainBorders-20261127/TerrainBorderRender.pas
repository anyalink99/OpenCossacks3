unit TerrainBorderRender;
interface
type
TBSet = set of 0..7;
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TV4 = record A, B, C, D: Single; end;
TMat = record M: array[0..15] of Single; end;
PMat = ^TMat;
TM96 = record M: array[0..23] of Single; end;
TRC4 = record V1: TV4; V2: TV4; A4: Integer; A0: Single; M: TM96; end;

TObjR = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
end;
TObjQ = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TObjR;
end;
TGLS = class;
TRec = record
  F0: TObjQ;
  F4: Integer;
  F8: TV4;
  F18: TV4;
  Pad28: array[0..$38-$28-1] of Byte;
  F38: PMat;
  Pad3C: array[0..$64-$3C-1] of Byte;
  F64: TGLS;
  Pad68: array[0..$88-$68-1] of Byte;
  F88: Integer;
end;

TShadow = class
  Reserved: array[4..$2F] of Byte;
  Enabled: Boolean;
  function IsReady: Boolean;
  procedure SetMode(Mode: Byte);
end;
TShadowContainer = class
  Reserved: array[4..$18F] of Byte;
  Shadow: TShadow;
end;
TEnvironment = class
  Reserved: array[4..$177] of Byte;
  Effects: TShadowContainer;
end;
TGLS = class(TObject)
  Pad0: array[0..$8F-5] of Byte;
  F8F: TBSet;
  Pad1: array[0..$140-$90-1] of Byte;
  F140: Single;
  F144: Single;
  procedure BeginShadow(Shadow: TShadow; var Context: TRec; Owner: TObject);
  procedure EndShadow(Shadow: TShadow; var Context: TRec);
  procedure dep_0088FC48(A, B: Single);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088F0E0(B: Byte; C: Boolean);
end;
PRec = ^TRec;
TMap = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B8FC(A, B: Integer): Single;
end;
TGrid = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082EDCC(A, B: Integer): Single;
end;
T114 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TGrid;
  Env: TEnvironment;
  ReservedD0: Integer;
  FD4: Integer;
  FD8: Integer;
end;
TFA0 = class(TObject)
  function dep_004EF158: Integer;
  function dep_004EF810(var P: TRec): Integer;
  procedure dep_004EFAFC(var P: TRec);
end;
TC8 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TFA0;
  function SphereCenter: TV4;
end;
TGLO = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TO58 = class(TObject)
  function dep_00777CD0: Single;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TO58;
  Pad1: array[0..$A8-$5C-1] of Byte;
  FA8: array[0..7] of TMap;
  FC8: array[0..7] of TC8;
  FE8: array[0..7] of TBSet;
  FF0: Boolean;
  FF1: Byte; FF2: Byte; FF3: Byte;
  FF4: array[0..7] of Integer;
  F114: T114;
  F118: Integer;
  F11C: Single;
  F120: Boolean;
  F121: Byte; F122: Byte; F123: Byte;
  F124: array[0..11] of TGLO;
  F154: Single;
  F158: Single;
  procedure dep_0077B6E4;
  procedure dep_0077C264(var P: TRec; M: TMap; A: TFA0; B: Integer);
  function SphereRadius(M: TMap): Single;
  function dep_007891F8(M: TMap): Integer;
  procedure RenderVisibleBorders(var P1: TRec; DrawSelf, DrawChildren: Boolean);
end;
function dep_004ED140(X: Integer): Boolean;
function dep_004CA154(X: TC8): Integer;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFDCC(X: Integer);
procedure dep_004AFD7C(X: Integer); stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD84(A, B: Integer); stdcall;
procedure dep_004AFC6C(A: Integer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCDC; stdcall;
procedure dep_004AFC7C(A: Integer); stdcall;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
procedure dep_004A328C(var V: TV3);
function dep_004A6A5C(X: Single): Integer;
function dep_004A698C(X: Single): Integer;
function dep_004A405C(const A, B: TMat): TMat;
function dep_004A7D00(const A: TMat): TM96;
var dep_008FA56C: Integer; dep_008FA570: Integer; dep_008FC6BC: PV3;
function SphereVisible(const Center: TV4; const Frustum: TRC4; Radius: Single): Boolean;
implementation
function SphereVisible(const Center: TV4; const Frustum: TRC4; Radius: Single): Boolean; begin Result := False; end;
function TC8.SphereCenter: TV4; begin end;
function TX.SphereRadius(M: TMap): Single; begin Result := 0; end;
function TShadow.IsReady: Boolean; begin Result := False; end;
procedure TShadow.SetMode(Mode: Byte); begin end;
procedure TGLS.BeginShadow(Shadow: TShadow; var Context: TRec; Owner: TObject); begin end;
procedure TGLS.EndShadow(Shadow: TShadow; var Context: TRec); begin end;
procedure TGLS.dep_0088FC48(A, B: Single); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure TGLS.dep_0088F0E0(B: Byte; C: Boolean); begin end;
function TMap.dep_0059B8FC(A, B: Integer): Single; begin Result := 0; end;
function TGrid.dep_0082EDCC(A, B: Integer): Single; begin Result := 0; end;
function TFA0.dep_004EF158: Integer; begin Result := 0; end;
function TFA0.dep_004EF810(var P: TRec): Integer; begin Result := 0; end;
procedure TFA0.dep_004EFAFC(var P: TRec); begin end;
function TO58.dep_00777CD0: Single; begin Result := 0; end;
procedure TX.dep_0077B6E4; begin end;
procedure TX.dep_0077C264(var P: TRec; M: TMap; A: TFA0; B: Integer); begin end;
function TX.dep_007891F8(M: TMap): Integer; begin Result := 0; end;
function dep_004ED140(X: Integer): Boolean; begin Result := False; end;
function dep_004CA154(X: TC8): Integer; begin Result := 0; end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFDCC(X: Integer); begin end;
procedure dep_004AFD7C(X: Integer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD84(A, B: Integer); stdcall; begin end;
procedure dep_004AFC6C(A: Integer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
function dep_004A7D00(const A: TMat): TM96; begin end;
procedure TX.RenderVisibleBorders(var P1: TRec; DrawSelf, DrawChildren: Boolean);
var LC: Integer; D10: Integer; L14, L18: Single; D1C, D20: Integer; L21, B22: Boolean; L28, L2C: Single; I, J: Integer; N: TV3; R: TRC4; L104: TMat; L144: TMat;
  procedure dep_0077CA80(var A: TGLO; var B: TC8; var C: TBSet);
  begin
    F120 := not F120;
  end;
  function dep_0077CB30(var A, B: TGLO; var C: TC8; var D: TBSet): Boolean;
  begin
    Result := F120;
  end;
begin
  I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; I := I; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; 
  B22 := 2 in P1.F64.F8F;
  L28 := P1.F64.F140;
  L2C := P1.F64.F144;
  P1.F64.dep_0088FC48(F154, F158);
  P1.F64.dep_0088EF90(26);
  L18 := 0.2;
  if not FF0 then dep_0077B6E4;
  if 1 in FE8[0] then begin
    if dep_004ED140(FC8[0].FA0.dep_004EF158) then Exclude(FE8[0], 1);
    dep_0077C264(P1, FA8[0], FC8[0].FA0, FF4[0]);
  end;
  if 1 in FE8[1] then begin
    if dep_004ED140(FC8[1].FA0.dep_004EF158) then Exclude(FE8[1], 1);
    dep_0077C264(P1, FA8[1], FC8[1].FA0, FF4[1]);
  end;
  if 1 in FE8[2] then begin
    if dep_004ED140(FC8[2].FA0.dep_004EF158) then Exclude(FE8[2], 1);
    dep_0077C264(P1, FA8[2], FC8[2].FA0, FF4[2]);
  end;
  if 1 in FE8[3] then begin
    if dep_004ED140(FC8[3].FA0.dep_004EF158) then Exclude(FE8[3], 1);
    dep_0077C264(P1, FA8[3], FC8[3].FA0, FF4[3]);
  end;
  if 1 in FE8[4] then begin
    if dep_004ED140(FC8[4].FA0.dep_004EF158) then Exclude(FE8[4], 1);
    dep_0077C264(P1, FA8[4], FC8[4].FA0, FF4[4]);
  end;
  if 1 in FE8[5] then begin
    if dep_004ED140(FC8[5].FA0.dep_004EF158) then Exclude(FE8[5], 1);
    dep_0077C264(P1, FA8[5], FC8[5].FA0, FF4[5]);
  end;
  if 1 in FE8[6] then begin
    if dep_004ED140(FC8[6].FA0.dep_004EF158) then Exclude(FE8[6], 1);
    dep_0077C264(P1, FA8[6], FC8[6].FA0, FF4[6]);
  end;
  if 1 in FE8[7] then begin
    if dep_004ED140(FC8[7].FA0.dep_004EF158) then Exclude(FE8[7], 1);
    dep_0077C264(P1, FA8[7], FC8[7].FA0, FF4[7]);
  end;
  if F114.Env.Effects.Shadow.Enabled and F114.Env.Effects.Shadow.IsReady then begin
    F114.Env.Effects.Shadow.SetMode(2);
    P1.F64.BeginShadow(F114.Env.Effects.Shadow, P1, Self);
  end;
  dep_008FA56C := 0;
  dep_008FA570 := 0;
  dep_004AFBBC($BA7, @L144);
  L104 := P1.F38^;
  R.V1 := P1.F8;
  R.V2 := P1.F18;
  R.A4 := P1.F88;
  R.A0 := F58.dep_00777CD0 + P1.F0.F4C.FA8;
  R.M := dep_004A7D00(dep_004A405C(L104, L144));
  if SphereVisible(FC8[0].SphereCenter, R, SphereRadius(FA8[0])) then begin
    dep_004AFDCC(FC8[0].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[0]));
    dep_0077CA80(F124[0], FC8[0], FE8[0]);
    dep_004AFDBC;
    FC8[0].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[0]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[2].SphereCenter, R, SphereRadius(FA8[2])) then begin
    dep_004AFDCC(FC8[2].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[2]));
    dep_0077CA80(F124[3], FC8[2], FE8[2]);
    dep_004AFDBC;
    FC8[2].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[2]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[5].SphereCenter, R, SphereRadius(FA8[5])) then begin
    dep_004AFDCC(FC8[5].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[5]));
    dep_0077CA80(F124[8], FC8[5], FE8[5]);
    dep_004AFDBC;
    FC8[5].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[5]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[7].SphereCenter, R, SphereRadius(FA8[7])) then begin
    dep_004AFDCC(FC8[7].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[7]));
    dep_0077CA80(F124[11], FC8[7], FE8[7]);
    dep_004AFDBC;
    FC8[7].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[7]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[6].SphereCenter, R, SphereRadius(FA8[6])) then begin
    dep_004AFDCC(FC8[6].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[6]));
    L21 := dep_0077CB30(F124[9], F124[10], FC8[6], FE8[6]);
    dep_004AFDBC;
    if F120 and (L21 <> False) then dep_004AFD84(F124[10].F8, $1300);
    if (not F120) or (F120 and (L21 <> False)) then begin
      dep_004AFC6C(4);
      for LC := 0 to F114.FD4 - 1 do begin
        I := dep_004A6A5C(F11C);
        J := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
        L14 := FA8[6].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[6].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.X;
        if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
        if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[6].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.Z;
        if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
        dep_004AFE94(dep_004A698C(LC / F11C) * F11C - F114.FD4 div 2, L14, F114.FD8 div 2 + F11C);
        I := 0;
        J := LC + 1;
        L14 := FA8[6].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, 0) - F114.FC8.dep_0082EDCC(J, 0)) + N.X;
        if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, 0) - F114.FC8.dep_0082EDCC(J + 1, 0)) + N.X;
        N.Z := F114.FC8.dep_0082EDCC(J, 1) - F114.FC8.dep_0082EDCC(J, 0);
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
        if LC = F114.FD4 - 1 then
          dep_004AFE94(LC - F114.FD4 div 2 + 1 + L18, L14, F114.FD8 div 2 - L18)
        else
          dep_004AFE94(LC - F114.FD4 div 2 + 1, L14, F114.FD8 div 2 - L18);
        I := 0;
        J := LC;
        L14 := FA8[6].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, 0) - F114.FC8.dep_0082EDCC(J, 0)) + N.X;
        if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, 0) - F114.FC8.dep_0082EDCC(J + 1, 0)) + N.X;
        N.Z := F114.FC8.dep_0082EDCC(J, 1) - F114.FC8.dep_0082EDCC(J, 0);
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
        if LC = 0 then
          dep_004AFE94(LC - F114.FD4 div 2 - L18, L14, F114.FD8 div 2 - L18)
        else
          dep_004AFE94(LC - F114.FD4 div 2, L14, F114.FD8 div 2 - L18);
        if LC mod dep_004A6A5C(F11C) = 0 then begin
          I := dep_004A6A5C(F11C);
          J := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          L14 := FA8[6].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[6].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[6].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
          dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2, L14, F114.FD8 div 2 + F11C);
          I := 0;
          J := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          L14 := FA8[6].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, 0) - F114.FC8.dep_0082EDCC(J, 0)) + N.X;
          if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, 0) - F114.FC8.dep_0082EDCC(J + 1, 0)) + N.X;
          N.Z := F114.FC8.dep_0082EDCC(J, 1) - F114.FC8.dep_0082EDCC(J, 0);
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
          if LC + F11C >= F114.FD4 - 1 then
            dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2 + L18, L14, F114.FD8 div 2 - L18)
          else
            dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2, L14, F114.FD8 div 2 - L18);
          I := dep_004A6A5C(F11C);
          J := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
          L14 := FA8[6].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[6].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[6].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[6].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[6].dep_0059B8FC(I, J) - FA8[6].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[6].F4, J / FA8[6].F8);
          dep_004AFE94(dep_004A698C(LC / F11C + 0) * F11C - F114.FD4 div 2, L14, F114.FD8 div 2 + F11C);
        end;
      end;
      dep_004AFCD4;
    end;
    if F120 and (L21 <> False) then dep_004AFCDC;
    if F120 then dep_004AFC7C(F124[10].F8);
    FC8[6].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[6]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[1].SphereCenter, R, SphereRadius(FA8[1])) then begin
    dep_004AFDCC(FC8[1].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[1]));
    L21 := dep_0077CB30(F124[1], F124[2], FC8[1], FE8[1]);
    dep_004AFDBC;
    if F120 and (L21 <> False) then dep_004AFD84(F124[2].F8, $1300);
    if (not F120) or (F120 and (L21 <> False)) then begin
      dep_004AFC6C(4);
      for LC := 0 to F114.FD4 - 1 do begin
        I := dep_004A6A5C(FA8[1].F4 - F11C);
        J := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
        L14 := FA8[1].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[1].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.X;
        if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
        if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[1].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.Z;
        if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
        dep_004AFE94(dep_004A698C(LC / F11C) * F11C - F114.FD4 div 2, L14, (-F114.FD8) div 2 - F11C);
        I := FA8[1].F4;
        J := LC;
        L14 := FA8[1].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8)) + N.X;
        if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J + 1, F114.FC8.F8)) + N.X;
        N.Z := F114.FC8.dep_0082EDCC(J, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8 - 1);
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
        if LC = 0 then
          dep_004AFE94(LC - F114.FD4 div 2 - L18, L14, (-F114.FD8) div 2 + L18)
        else
          dep_004AFE94(LC - F114.FD4 div 2, L14, (-F114.FD8) div 2 + L18);
        I := FA8[1].F4;
        J := LC + 1;
        L14 := FA8[1].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8)) + N.X;
        if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J + 1, F114.FC8.F8)) + N.X;
        N.Z := F114.FC8.dep_0082EDCC(J, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8 - 1);
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
        if LC = F114.FD4 - 1 then
          dep_004AFE94(LC - F114.FD4 div 2 + 1 + L18, L14, (-F114.FD8) div 2 + L18)
        else
          dep_004AFE94(LC - F114.FD4 div 2 + 1, L14, (-F114.FD8) div 2 + L18);
        if LC mod dep_004A6A5C(F11C) = 0 then begin
          I := dep_004A6A5C(FA8[1].F4 - F11C);
          J := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          L14 := FA8[1].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[1].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[1].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
          dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2, L14, (-F114.FD8) div 2 - F11C);
          I := dep_004A6A5C(FA8[1].F4 - F11C);
          J := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
          L14 := FA8[1].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[1].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[6].F8 then N.X := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[1].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[1].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[6].F4 then N.Z := (FA8[1].dep_0059B8FC(I, J) - FA8[1].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
          dep_004AFE94(dep_004A698C(LC / F11C + 0) * F11C - F114.FD4 div 2, L14, (-F114.FD8) div 2 - F11C);
          I := FA8[1].F4;
          J := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          L14 := FA8[1].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if J > 0 then N.X := (F114.FC8.dep_0082EDCC(J - 1, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8)) + N.X;
          if J < F114.FC8.F4 then N.X := (F114.FC8.dep_0082EDCC(J, F114.FC8.F8) - F114.FC8.dep_0082EDCC(J + 1, F114.FC8.F8)) + N.X;
          N.Z := F114.FC8.dep_0082EDCC(J, F114.FC8.F8 - 1) - F114.FC8.dep_0082EDCC(J, F114.FC8.F8);
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[1].F4, J / FA8[1].F8);
          if LC + F11C >= F114.FD4 then
            dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2 + L18, L14, (-F114.FD8) div 2 + L18)
          else
            dep_004AFE94(dep_004A698C(LC / F11C + 1) * F11C - F114.FD4 div 2, L14, (-F114.FD8) div 2 + L18);
        end;
      end;
      dep_004AFCD4;
    end;
    if F120 and (L21 <> False) then dep_004AFCDC;
    if F120 then dep_004AFC7C(F124[2].F8);
    FC8[1].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[1]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[4].SphereCenter, R, SphereRadius(FA8[4])) then begin
    dep_004AFDCC(FC8[4].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[4]));
    L21 := dep_0077CB30(F124[6], F124[7], FC8[4], FE8[4]);
    dep_004AFDBC;
    if F120 and (L21 <> False) then dep_004AFD84(F124[7].F8, $1300);
    if (not F120) or (F120 and (L21 <> False)) then begin
      dep_004AFC6C(4);
      for LC := 0 to F114.FD8 - 1 do begin
        I := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
        J := dep_004A6A5C(F11C);
        L14 := FA8[4].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[4].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.X;
        if dep_004A6A5C(J + F11C) < FA8[4].F8 then N.X := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
        if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[4].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.Z;
        if dep_004A6A5C(I + F11C) < FA8[4].F4 then N.Z := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
        dep_004AFE94(F114.FD4 div 2 + F11C, L14, dep_004A698C(LC / F11C) * F11C - F114.FD8 div 2);
        I := LC;
        J := 0;
        L14 := FA8[4].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        N.X := F114.FC8.dep_0082EDCC(F114.FC8.F4 - 1, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I);
        if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I)) + N.Z;
        if I <= F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I + 1))) + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
        if LC = 0 then
          dep_004AFE94(F114.FD4 div 2 - L18, L14, LC - F114.FD8 div 2 - L18)
        else
          dep_004AFE94(F114.FD4 div 2 - L18, L14, LC - F114.FD8 div 2);
        I := LC + 1;
        J := 0;
        L14 := FA8[4].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        N.X := F114.FC8.dep_0082EDCC(F114.FC8.F4 - 1, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I);
        if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I)) + N.Z;
        if I < F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I + 1))) + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
        if LC = F114.FD8 - 1 then
          dep_004AFE94(F114.FD4 div 2 - L18, L14, LC - F114.FD8 div 2 + 1 + L18)
        else
          dep_004AFE94(F114.FD4 div 2 - L18, L14, LC - F114.FD8 div 2 + 1);
        if LC mod dep_004A6A5C(F11C) = 0 then begin
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          J := dep_004A6A5C(F11C);
          L14 := FA8[4].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[4].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[4].F8 then N.X := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[4].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[4].F4 then N.Z := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
          dep_004AFE94(F114.FD4 div 2 + F11C, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2);
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 0) * F11C);
          J := dep_004A6A5C(F11C);
          L14 := FA8[4].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[4].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[4].F8 then N.X := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[4].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[4].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[4].F4 then N.Z := (FA8[4].dep_0059B8FC(I, J) - FA8[4].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
          dep_004AFE94(F114.FD4 div 2 + F11C, L14, dep_004A698C(LC / F11C + 0) * F11C - F114.FD8 div 2);
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          J := 0;
          L14 := FA8[4].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          N.X := F114.FC8.dep_0082EDCC(F114.FC8.F4 - 1, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I);
          if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I)) + N.Z;
          if I <= F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(F114.FC8.F4, F114.FC8.F8 - (I + 1))) + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[4].F4, J / FA8[4].F8);
          if LC + F11C >= F114.FD8 then
            dep_004AFE94(F114.FD4 div 2 - L18, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2 + L18)
          else
            dep_004AFE94(F114.FD4 div 2 - L18, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2);
        end;
      end;
      dep_004AFCD4;
    end;
    if F120 and (L21 <> False) then dep_004AFCDC;
    if F120 then dep_004AFC7C(F124[7].F8);
    FC8[4].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[4]));
    Inc(dep_008FA570);
  end;
  if SphereVisible(FC8[3].SphereCenter, R, SphereRadius(FA8[3])) then begin
    dep_004AFDCC(FC8[3].FA0.dep_004EF810(P1));
    dep_004AFD7C(dep_004CA154(FC8[3]));
    L21 := dep_0077CB30(F124[4], F124[5], FC8[3], FE8[3]);
    dep_004AFDBC;
    if F120 and (L21 <> False) then dep_004AFD84(F124[5].F8, $1300);
    if (not F120) or (F120 and (L21 <> False)) then begin
      dep_004AFC6C(4);
      for LC := 0 to F114.FD8 - 1 do begin
        I := dep_004A6A5C(dep_004A698C(LC / F11C) * F11C);
        J := dep_004A6A5C(FA8[3].F8 - F11C);
        L14 := FA8[3].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[3].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.X;
        if dep_004A6A5C(J + F11C) < FA8[3].F8 then N.X := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
        if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[3].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.Z;
        if dep_004A6A5C(I + F11C) < FA8[3].F4 then N.Z := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
        dep_004A328C(N);
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
        dep_004AFE94((-F114.FD4) div 2 - F11C, L14, dep_004A698C(LC / F11C) * F11C - F114.FD8 div 2);
        I := LC + 1;
        J := dep_004A6A5C(FA8[3].F8);
        L14 := FA8[3].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        N.X := F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(1, F114.FC8.F8 - I);
        if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I)) + N.Z;
        if I <= F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I + 1))) + N.Z;
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
        if LC = F114.FD8 - 1 then
          dep_004AFE94((-F114.FD4) div 2 + L18, L14, LC - F114.FD8 div 2 + 1 + L18)
        else
          dep_004AFE94((-F114.FD4) div 2 + L18, L14, LC - F114.FD8 div 2 + 1);
        I := LC;
        J := dep_004A6A5C(FA8[3].F8);
        L14 := FA8[3].dep_0059B8FC(I, J);
        N := dep_008FC6BC^;
        N.X := F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(1, F114.FC8.F8 - I);
        if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I)) + N.Z;
        if I <= F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I + 1))) + N.Z;
        dep_004AFD94(@N);
        dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
        if LC = 0 then
          dep_004AFE94((-F114.FD4) div 2 + L18, L14, LC - F114.FD8 div 2 - L18)
        else
          dep_004AFE94((-F114.FD4) div 2 + L18, L14, LC - F114.FD8 div 2);
        if LC mod dep_004A6A5C(F11C) = 0 then begin
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          J := dep_004A6A5C(FA8[3].F8 - F11C);
          L14 := FA8[3].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[3].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[3].F8 then N.X := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[3].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[3].F4 then N.Z := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
          dep_004AFE94((-F114.FD4) div 2 - F11C, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2);
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 1) * F11C);
          J := dep_004A6A5C(FA8[3].F8);
          L14 := FA8[3].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          N.X := F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(1, F114.FC8.F8 - I);
          if I > 0 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I - 1)) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I)) + N.Z;
          if I <= F114.FC8.F8 then N.Z := (F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - I) - F114.FC8.dep_0082EDCC(0, F114.FC8.F8 - (I + 1))) + N.Z;
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
          if LC + F11C >= F114.FD8 then
            dep_004AFE94((-F114.FD4) div 2 + L18, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2 + L18)
          else
            dep_004AFE94((-F114.FD4) div 2 + L18, L14, dep_004A698C(LC / F11C + 1) * F11C - F114.FD8 div 2);
          I := dep_004A6A5C(dep_004A698C(LC / F11C + 0) * F11C);
          J := dep_004A6A5C(FA8[3].F8 - F11C);
          L14 := FA8[3].dep_0059B8FC(I, J);
          N := dep_008FC6BC^;
          if dep_004A6A5C(J - F11C) > 0 then N.X := (FA8[3].dep_0059B8FC(I, dep_004A6A5C(J - F11C)) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.X;
          if dep_004A6A5C(J + F11C) < FA8[3].F8 then N.X := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(I, dep_004A6A5C(J + F11C))) / F11C + N.X;
          if dep_004A6A5C(I - F11C) > 0 then N.Z := (FA8[3].dep_0059B8FC(dep_004A6A5C(I - F11C), J) - FA8[3].dep_0059B8FC(I, J)) / F11C + N.Z;
          if dep_004A6A5C(I + F11C) < FA8[3].F4 then N.Z := (FA8[3].dep_0059B8FC(I, J) - FA8[3].dep_0059B8FC(dep_004A6A5C(I + F11C), J)) / F11C + N.Z;
          dep_004A328C(N);
          dep_004AFD94(@N);
          dep_004AFDFC(1 - I / FA8[3].F4, J / FA8[3].F8);
          dep_004AFE94((-F114.FD4) div 2 - F11C, L14, dep_004A698C(LC / F11C + 0) * F11C - F114.FD8 div 2);
        end;
      end;
      dep_004AFCD4;
    end;
    if F120 and (L21 <> False) then dep_004AFCDC;
    if F120 then dep_004AFC7C(F124[5].F8);
    FC8[3].FA0.dep_004EFAFC(P1);
    Inc(dep_008FA56C, dep_007891F8(FA8[3]));
    Inc(dep_008FA570);
  end;
  if F114.Env.Effects.Shadow.Enabled and F114.Env.Effects.Shadow.IsReady then P1.F64.EndShadow(F114.Env.Effects.Shadow, P1);
  P1.F64.dep_0088F0E0(26, B22);
  P1.F64.dep_0088FC48(L28, L2C);
end;
end.
