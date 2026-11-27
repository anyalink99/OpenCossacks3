unit GB0081D3FC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = record X, Y, Z, W: Single; end;
TR48 = array[0..3] of TVec3;
TA64 = array[0..3] of TVec4;
TMat = record R: array[0..3] of TVec4; end;
PMat = ^TMat;
TCam = class(TObject) Pad0: array[0..$C4-5] of Byte; FC4: TR48; FF4: TR48; Pad1: array[0..$12C-$124-1] of Byte; F12C: Single;
  procedure dep_0082AC38(const A, B: TMat);
  procedure dep_0082B4F4(var R: TR48);
  function dep_0082B850: Single;
end;
T4C = class(TObject) function dep_004CD2F4: TVec4; end;
T5C = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: T4C; end;
TOV = class(TObject) Pad0: array[0..$1C-5] of Byte; F1C: TVec4; end;
TX = class(TObject) Pad0: array[0..$5C-5] of Byte; F5C: T5C; Pad1: array[0..$B4-$60-1] of Byte; FB4, FB8: Integer;
  Pad2: array[0..$E4-$BC-1] of Byte; FE4, FE8: TOV; Pad3: array[0..3] of Byte; FF0: Single; FF4: TMat; F134: TMat; F174: TCam;
  F178, F17C, F180: Single; Pad4: array[0..3] of Byte; F188: Single; Pad5: array[0..$1A8-$18C-1] of Byte; F1A8: Single;
  procedure dep_0081D2FC(const R: TR48; var A, B: Single);
  procedure dep_0081C6C0(const PA, PB, PC, PD: TVec4; var Res: TMat);
  function dep_0081C638(const Q: TR48; const M: TMat): TR48;
  procedure sub_0081D88C;
end;
procedure U(const X);
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDA4(L, R, B, T, N, F: Double); stdcall;
procedure dep_004AFBBC(P: Cardinal; Q: Pointer); stdcall;
procedure dep_004AFEE4(A, B, C, D, E, F, G, H, I: Double); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_0050EA00(var A, B, C, D: TVec3);
procedure dep_0050F0BC(var A: TR48; const B: TR48);
procedure dep_0050F524(var A: TR48; const B: TR48);
procedure dep_0050FED0(var A: TR48);
function dep_00829FC0(const A, B: TR48): TR48;
function dep_004A257C(const A, B: TVec4): TVec4;
procedure dep_004A21A0(var D: TVec3; const S: TVec4);
procedure dep_00828914(const A: TVec3; const B, C: TR48; S: Single; var P, Q, R: TVec3; var X, Y: Single);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
procedure dep_004A227C(var D: TVec4; const S: TVec3; W: Single);
function dep_004A3224(const V: TVec4): Single;
function dep_004A59E8(const A, B, C: TVec3): Single;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004A3418(var V: TVec4);
procedure dep_004A35F4(var V: TVec4; S: Single);
function dep_004A238C(const A, B: TVec4): TVec4;
var dep_008FC308: PVec3; dep_008FC428: ^Single; dep_008FC984: PMat;
implementation
function TX.dep_0081C638(const Q: TR48; const M: TMat): TR48; begin end;
function dep_00829FC0(const A, B: TR48): TR48; begin end;
procedure TCam.dep_0082AC38(const A, B: TMat); begin end;
procedure TCam.dep_0082B4F4(var R: TR48); begin end;
function TCam.dep_0082B850: Single; begin Result := 0; end;
function T4C.dep_004CD2F4: TVec4; begin end;
procedure TX.dep_0081D2FC(const R: TR48; var A, B: Single); begin end;
procedure TX.dep_0081C6C0(const PA, PB, PC, PD: TVec4; var Res: TMat); begin end;
procedure U(const X); begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDA4(L, R, B, T, N, F: Double); stdcall; begin end;
procedure dep_004AFBBC(P: Cardinal; Q: Pointer); stdcall; begin end;
procedure dep_004AFEE4(A, B, C, D, E, F, G, H, I: Double); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_0050EA00(var A, B, C, D: TVec3); begin end;
procedure dep_0050F0BC(var A: TR48; const B: TR48); begin end;
procedure dep_0050F524(var A: TR48; const B: TR48); begin end;
procedure dep_0050FED0(var A: TR48); begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
procedure dep_004A21A0(var D: TVec3; const S: TVec4); begin end;
procedure dep_00828914(const A: TVec3; const B, C: TR48; S: Single; var P, Q, R: TVec3; var X, Y: Single); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
procedure dep_004A227C(var D: TVec4; const S: TVec3; W: Single); begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
function dep_004A59E8(const A, B, C: TVec3): Single; begin Result := 0; end;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4; begin end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_0081D88C;
var A30, A60, A90, AC0, AF0, A120: TR48; L124, L128: Single; A158, A18C: TR48; L190, L194, L198, L19C: Single; L1A0, L1A4, L1A8, L1AC, L1B0, L1B4: Single; L1C0, L1CC, L1D8, L1E4: TVec3; A214, L244, L274, L2A4: TR48; A2E4: TA64; L324: TMat; L334, L344, L354: TVec4; I: Integer;
  function sub_0081D3FC: TR48;
  begin
    L124 := dep_004A3528(dep_004A2504(AF0[0], AF0[1]), dep_004A2504(A120[0], A120[1]));
    L128 := dep_004A3528(dep_004A2504(AF0[0], AF0[1]), dep_004A2504(AF0[2], AF0[3]));
    if (Abs(L124) > 0.9999) and (Abs(L128) > 0.99999) then
    begin
      if dep_004A31FC(A158[0]) > dep_008FC428^ then
      begin
        A30 := dep_0081C638(A158, F134);
        A30 := dep_0081C638(A30, FF4);
      end;
      if dep_004A31FC(A18C[0]) > dep_008FC428^ then
      begin
        A60 := dep_0081C638(A18C, F134);
        A60 := dep_0081C638(A60, FF4);
      end;
      if dep_004A31FC(A120[0]) > dep_008FC428^ then
      begin
        A90 := dep_0081C638(A120, F134);
        A90 := dep_0081C638(A90, FF4);
      end;
      if dep_004A31FC(AF0[0]) > dep_008FC428^ then
      begin
        AC0 := dep_0081C638(AF0, F134);
        AC0 := dep_0081C638(AC0, FF4);
      end;
    end;
    dep_0050FED0(A30);
    dep_0050FED0(A60);
    dep_0050FED0(A90);
    dep_0050FED0(AC0);
    dep_0050EA00(A30[0], A30[1], A30[2], A30[3]);
    dep_0050F0BC(A60, A30);
    dep_0050F524(A60, A30);
    dep_0050F0BC(A90, A30);
    dep_0050F524(A90, A30);
    dep_0050F0BC(AC0, A30);
    dep_0050F524(AC0, A30);
    if dep_004A31FC(A60[0]) > dep_008FC428^ then
      Result := dep_00829FC0(A30, A60)
    else
      Result := A30;
    if (L190 - L194) * (L198 - L194) < 0 then
      Result := dep_00829FC0(Result, A90);
    if (L190 - L19C) * (L198 - L19C) < 0 then
      Result := dep_00829FC0(Result, AC0);
  end;
var Q: Integer;
begin
  for I := 0 to 3 do begin
    A30[I] := dep_008FC308^;
    A60[I] := dep_008FC308^;
  end;
  F174.dep_0082AC38(FF4, F134);
  with F174 do begin
    L244 := FC4;
    L274 := FF4;
  end;
  L324 := dep_008FC984^;
  L198 := F178;
  F174.F12C := L198;
  F174.dep_0082B4F4(A158);
  for I := 0 to 3 do
    if dep_004A31FC(A158[I]) > dep_008FC428^ then A158[I].Y := L198;
  L194 := F174.dep_0082B850 - 0.1;
  F174.F12C := L194;
  F174.dep_0082B4F4(A120);
  for I := 0 to 3 do
    if dep_004A31FC(A120[I]) > dep_008FC428^ then A120[I].Y := L194;
  L190 := (F17C - F178) * F1A8 + F178 + F188;
  F174.F12C := L190;
  F174.dep_0082B4F4(A18C);
  for I := 0 to 3 do
    if dep_004A31FC(A18C[I]) > dep_008FC428^ then A18C[I].Y := L190;
  if F5C.F4C.dep_004CD2F4.Y < 0 then L19C := L244[0].Y - dep_008FC428^
  else L19C := L244[1].Y - dep_008FC428^;
  F174.F12C := L19C;
  F174.dep_0082B4F4(AF0);
  for I := 0 to 3 do
    if dep_004A31FC(AF0[I]) > dep_008FC428^ then AF0[I].Y := L19C;
  dep_0050EA00(A158[0], A158[1], A158[2], A158[3]);
  dep_0050F0BC(A18C, A158);
  dep_0050F524(A18C, A158);
  dep_0050F0BC(A120, A158);
  dep_0050F524(A120, A158);
  dep_0050F0BC(AF0, A158);
  dep_0050F524(AF0, A158);
  dep_004AFC5C(0, 0, FB4, FB8);
  dep_004AFD74($1701);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFD4C;
  dep_004A21A0(L1C0, dep_004A257C(FE4.F1C, FE8.F1C));
  dep_00828914(L1C0, L244, L274, FF0, L1CC, L1D8, L1E4, L1A0, L1A4);
  dep_004AFD74($1701);
  dep_004AFD4C;
  dep_004AFDA4(-L1A0, L1A0, -L1A4, L1A4, 0, FF0);
  dep_004AFBBC($BA7, @FF4);
  dep_004AFD74($1700);
  dep_004AFD4C;
  dep_004AFEE4(L1CC.X, L1CC.Y, L1CC.Z, L1D8.X, L1D8.Y, L1D8.Z, L1E4.X, L1E4.Y, L1E4.Z);
  dep_004AFBBC($BA6, @F134);
  L2A4 := sub_0081D3FC;
  dep_0081D2FC(L2A4, L1A0, L1A4);
  dep_004AFD74($1701);
  dep_004AFD4C;
  dep_004AFDA4(-L1A0, L1A0, -L1A4, L1A4, 0, FF0);
  dep_004AFBBC($BA7, @FF4);
  dep_004AFD74($1700);
  dep_004AFD4C;
  dep_004AFEE4(L1CC.X, L1CC.Y, L1CC.Z, L1D8.X, L1D8.Y, L1D8.Z, L1E4.X, L1E4.Y, L1E4.Z);
  dep_004AFBBC($BA6, @F134);
  L2A4 := sub_0081D3FC;
  dep_0050EA00(L2A4[0], L2A4[1], L2A4[2], L2A4[3]);
  dep_0050FED0(L2A4);
  L124 := dep_004A3528(dep_004A368C(dep_004A2504(L2A4[0], L2A4[1]), 1000), dep_004A368C(dep_004A2504(L2A4[2], L2A4[3]), 1000));
  A214 := L2A4;
  for I := 0 to 3 do begin
    dep_004A227C(A2E4[I], A214[I], 0);
    A2E4[I].Z := -0.4;
    A2E4[I].W := 1;
  end;
  L1B0 := dep_004A3224(dep_004A257C(A2E4[0], A2E4[1]));
  L1B4 := dep_004A3224(dep_004A257C(A2E4[2], A2E4[3]));
  L1A8 := dep_004A59E8(A214[0], A214[2], dep_004A2504(A214[2], A214[3]));
  if L1A8 / (L1B0 / L1B4) < F180 then begin
    L1AC := F180 * L1B0 / L1A8;
    dep_004A229C(L334, dep_004A2888(A2E4[2], A2E4[3], 0.5, 0.5));
    dep_004A229C(L344, dep_004A257C(A2E4[2], L334));
    dep_004A229C(L354, dep_004A257C(A2E4[3], L334));
    dep_004A3418(L344);
    dep_004A35F4(L344, L1AC / 2);
    dep_004A3418(L354);
    dep_004A35F4(L354, L1AC / 2);
    dep_004A229C(A2E4[2], dep_004A238C(L334, L344));
    dep_004A229C(A2E4[3], dep_004A238C(L334, L354));
  end;
  L124 := dep_004A3528(dep_004A2504(A214[0], A214[1]), dep_004A2504(A214[2], A214[3]));
  L1AC := Abs(dep_004A31FC(dep_004A2504(A214[0], A214[3])) - dep_004A31FC(dep_004A2504(A214[2], A214[1])));
  if dep_004A31FC(A214[0]) > dep_008FC428^ then
    if dep_004A31FC(dep_004A2504(A214[0], A214[1])) - dep_004A31FC(dep_004A2504(A214[2], A214[3])) > -0.00001 then
      dep_0081C6C0(A2E4[0], A2E4[1], A2E4[2], A2E4[3], L324);
  dep_004AFD74($1701);
  dep_004AFD4C;
  dep_004AFD7C(@L324);
  dep_004AFDA4(-L1A0, L1A0, -L1A4, L1A4, 0, FF0);
  dep_004AFBBC($BA7, @FF4);
  dep_004AFD74($1700);
end;
end.
