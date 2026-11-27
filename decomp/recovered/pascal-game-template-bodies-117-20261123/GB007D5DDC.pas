unit GB007D5DDC;
interface
{$G+}
uses GC007D5DDC;
type
TSet8 = set of 0..7;
TPosObj = class(TObject)
  function dep_00890D28: TVec3;
end;
TCC = class(TObject)
  F4: array[0..60] of Integer;
  FF8: Single;
  FFC, F100, F104, F108: Integer;
  F10C: Single;
  function dep_007D1CF8: Boolean;
end;
TFA4 = class(TObject)
  F4: array[0..60] of Integer;
  FF8: Single;
end;
TF76A8 = class(TObject)
  F4: array[0..61] of Integer;
  FFC: Integer;
end;
TF198 = class(TObject)
  F4, F8, FC: Integer;
  F10: Single;
  procedure dep_0082BC70;
end;
TP = class;
TF8B = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure VA4(P: TPosObj); virtual;
end;
TF8 = class(TF8B)
  F4: array[0..15] of Integer;
  F44: TPosObj;
  F48, F4C, F50: Integer;
  F54: TSet8;
  F58: array[0..18] of Integer;
  FA4: TFA4;
  FA8: Integer;
  FAC: TP;
  FB0: array[0..6] of Integer;
  FCC: TCC;
  FD0: array[0..49] of Integer;
  F198: TF198;
  F19C: Boolean;
  function dep_007C770C: Integer;
  function dep_007C772C: Integer;
  function dep_007C76A8: TF76A8;
  procedure dep_007CA310(I: Integer);
  function dep_007CC45C: TVec3;
end;
TP = class(TObject)
  F4: array[0..33] of Integer;
  F8C: Single;
  F90: array[0..6] of Integer;
  FAC: Pointer;
  FB0: array[0..44] of Integer;
  F164: TF8;
  F168: array[0..6] of Integer;
  F184: Boolean;
  F188, F18C: TF8;
end;
TItem = class(TObject)
  F4, F8, FC: Integer;
  F10: Pointer;
end;
TL89 = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
T872 = class(TObject)
  F4, F8: Integer;
  FC: Single;
end;
TFEC = class(TObject)
  F4: array[0..5] of Integer;
  F1C, F20, F24: Single;
  function dep_00872130(I: Integer): T872;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC, F10, F14, F18: Integer;
  F1C: Boolean;
  F20: TVec3;
  F2C: Integer;
  F30: Single;
  F34: Integer;
  F38, F3C, F40: Single;
  F44: Integer;
  F48: Boolean;
  F4C, F50, F54, F58, F5C, F60, F64, F68: Integer;
  F6C: array[0..47] of Integer;
  F12C, F130: Integer;
  F134: Boolean;
  F138, F13C, F140, F144, F148: Single;
  F14C, F150, F154: Integer;
  F158: Boolean;
  procedure dep_007D223C;
  procedure dep_007D5CF4(V: Single);
  procedure dep_007D0910(V: Single);
  procedure dep_007D0AD4(A: Single; D: Double);
  procedure dep_007D09E4(var D: Double);
  procedure dep_007D23CC(B: Boolean);
  procedure dep_007D1AA0(B: Boolean);
  procedure sub_007D5DDC(DT: Double);
end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A6E64(A, B, C: Single): Single;
function dep_004A64E4(A: Single): Single;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2520(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A67B8(A: Single): Single;
function dep_004A6520(A: Single): Single;
implementation
function TPosObj.dep_00890D28: TVec3; begin end;
function TCC.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TF198.dep_0082BC70; begin end;
procedure TF8B.V00; begin end; procedure TF8B.V01; begin end; procedure TF8B.V02; begin end; procedure TF8B.V03; begin end;
procedure TF8B.V04; begin end; procedure TF8B.V05; begin end; procedure TF8B.V06; begin end; procedure TF8B.V07; begin end;
procedure TF8B.V08; begin end; procedure TF8B.V09; begin end; procedure TF8B.V10; begin end; procedure TF8B.V11; begin end;
procedure TF8B.V12; begin end; procedure TF8B.V13; begin end; procedure TF8B.V14; begin end; procedure TF8B.V15; begin end;
procedure TF8B.V16; begin end; procedure TF8B.V17; begin end; procedure TF8B.V18; begin end; procedure TF8B.V19; begin end;
procedure TF8B.V20; begin end; procedure TF8B.V21; begin end; procedure TF8B.V22; begin end; procedure TF8B.V23; begin end;
procedure TF8B.V24; begin end; procedure TF8B.V25; begin end; procedure TF8B.V26; begin end; procedure TF8B.V27; begin end;
procedure TF8B.V28; begin end; procedure TF8B.V29; begin end; procedure TF8B.V30; begin end; procedure TF8B.V31; begin end;
procedure TF8B.V32; begin end; procedure TF8B.V33; begin end; procedure TF8B.V34; begin end; procedure TF8B.V35; begin end;
procedure TF8B.V36; begin end; procedure TF8B.V37; begin end; procedure TF8B.V38; begin end; procedure TF8B.V39; begin end;
procedure TF8B.V40; begin end;
procedure TF8B.VA4(P: TPosObj); begin end;
function TF8.dep_007C770C: Integer; begin Result := 0; end;
function TF8.dep_007C772C: Integer; begin Result := 0; end;
function TF8.dep_007C76A8: TF76A8; begin Result := nil; end;
procedure TF8.dep_007CA310(I: Integer); begin end;
function TF8.dep_007CC45C: TVec3; begin end;
function TL89.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TFEC.dep_00872130(I: Integer): T872; begin Result := nil; end;

procedure TX.dep_007D223C; begin end;
procedure TX.dep_007D5CF4(V: Single); begin end;
procedure TX.dep_007D0910(V: Single); begin end;
procedure TX.dep_007D0AD4(A: Single; D: Double); begin end;
procedure TX.dep_007D09E4(var D: Double); begin end;
procedure TX.dep_007D23CC(B: Boolean); begin end;
procedure TX.dep_007D1AA0(B: Boolean); begin end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2520(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
procedure TX.sub_007D5DDC(DT: Double);
var
  L4: Single;
  L10: Double;
  L11: Boolean;
  L18, L1C, L20, L24: Single;
  L28: TF8;
  V34, V40, V4C, V58, V64, V70, V7C, V88: TVec3;
  B: Boolean;
begin
  with V34 do
  begin
  dep_007D223C;
  L11 := False;
  L10 := DT;
  B := False;
  L28 := F8.FAC.F164;
  dep_004A21B4(V34, F8.F44.dep_00890D28);
  Y := 0;
  V40 := F20;
  V40.Y := 0;
  L4 := dep_005103E0(V40, V34);
  if not F48 and F134 and (F3C * 2 < L4) and (F12C >= 0) and (F154 <> 0) then
  begin
    F158 := True;
    F8.dep_007CA310(F154);
  end;
  while F48 and (L10 > dep_008F5CC4) and not B do
  begin
    F158 := False;
    dep_007D5CF4(dep_004A6E64(Sqr(L4 / F148), F138, F13C));
    F38 := dep_004A6E64(Sqr(L4 / F148), F140, F144);
    L11 := True;
    dep_004A21B4(V34, F8.F44.dep_00890D28);
    Y := 0;
    V40 := F20;
    V40.Y := 0;
    dep_005103E0(V40, V34);
    L1C := F30 / F2C / (dep_004A64E4(F38) / F34);
    V64 := F8.dep_007CC45C;
    V64.Y := 0;
    V88 := dep_004A3C30(V64, Pi / 2);
    dep_004A3308(V88);
    V88 := dep_004A368C(V88, L1C);
    V70 := dep_004A2338(F8.F44.dep_00890D28, V88);
    V70.Y := 0;
    L20 := dep_005103E0(F20, V70) - F3C;
    V7C := dep_004A2504(F8.F44.dep_00890D28, V88);
    V7C.Y := 0;
    L24 := dep_005103E0(F20, V7C) - F3C;
    V4C := dep_004A2520(F20, F8.F44.dep_00890D28);
    V4C.Y := 0;
    V58 := F8.dep_007CC45C;
    V58.Y := 0;
    dep_004A328C(V58);
    if dep_0050FD4C(V4C, dep_008F4A98) then
      V4C := V58;
    L18 := dep_004A6E64(dep_004A3528(V4C, V58), -1, 1);
    if (L20 < L1C) or (L24 < L1C) then
    begin
      if dep_004A2A60(V4C, V58).Y > 0 then
        dep_007D0910(dep_004A6520(dep_004A67B8(L18)))
      else
        dep_007D0910(-dep_004A6520(dep_004A67B8(L18)));
    end
    else if L18 < F40 then
    begin
      if dep_004A2A60(V4C, V58).Y > 0 then
        dep_007D0AD4(1, L10)
      else
        dep_007D0AD4(-1, L10);
    end
    else
    begin
      if dep_004A2A60(V4C, V58).Y > 0 then
        dep_007D0910(dep_004A6520(dep_004A67B8(L18)))
      else
        dep_007D0910(-dep_004A6520(dep_004A67B8(L18)));
    end;
    dep_007D09E4(L10);
    dep_004A21B4(V34, F8.F44.dep_00890D28);
    Y := 0;
    V40 := F20;
    V40.Y := 0;
    L4 := dep_005103E0(V40, V34);
    if not (L4 > F3C) then
      if F1C then
      begin
        dep_007D23CC(False);
        if Pointer(F68) <> nil then
          F8.dep_007CA310(F68);
      end
      else
      begin
        if (L28 = nil) or not L28.FCC.dep_007D1CF8 then
        begin
          dep_007D1AA0(False);
          if Pointer(F5C) <> nil then
            F8.dep_007CA310(F5C);
        end;
        B := True;
      end;
  end;
  if L11 or (4 in F8.F54) then
    with F8 do
    begin
      if F19C then
        F198.dep_0082BC70;
      VA4(F44);
    end;
  end;
end;
end.
