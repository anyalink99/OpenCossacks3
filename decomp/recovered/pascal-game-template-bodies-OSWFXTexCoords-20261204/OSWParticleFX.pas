unit OSWParticleFX;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
TVecArr = array[0..65535] of TVec3;
PVecArr = ^TVecArr;
TR32 = record
  F0, F4, F8, FC, F10, F14, F18, F1C: Single;
end;
PR32 = ^TR32;
TM = array[0..3] of Single;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVecArr;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54(const V: TVec3); virtual;
end;
TG = class(TObject)
  function dep_004A9D98(I: Integer): TVec3;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec3;
end;
TC = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: TVec3;
  Pad1: array[0..$2C-$20-1] of Byte;
  F2C: Single;
  F30: Double;
  F38: Single;
end;
TP = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: Double;
  Pad1: array[0..$90-$78-1] of Byte;
  F90: Boolean;
  F91: Boolean;
  Pad2: array[0..$E0-$92-1] of Byte;
  FE0: TG;
  FE4: TL;
  Pad3: array[0..$F0-$E8-1] of Byte;
  FF0: TP;
  Pad4: array[0..$100-$F4-1] of Byte;
  F100: Byte;
  F101: Byte;
  procedure dep_0088CDC4(L: TL; const V: TVec3);
  function dep_0088CB9C(var A, B: Single): Boolean;
  procedure dep_0088C730(var D: Single; var M1, M2: TM);
  procedure dep_0088C92C(var D: Single; var M: TM);
  procedure dep_0088CA60(var D: Single; var M: TM);
  procedure sub_0088D440(A: TA; C: TC);
end;
const
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1) }
  ParticleQuadTexCoords: TR32 = (F0: 1; F4: 1; F8: 0; FC: 1; F10: 0; F14: 0; F18: 1; F1C: 0);
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1) }
  ParticleAtlasTexCoords: array[0..3] of TR32 = (
    (F0: 1; F4: 1; F8: 0.5; FC: 1; F10: 0.5; F14: 0.5; F18: 1; F1C: 0.5),
    (F0: 0.5; F4: 1; F8: 0; FC: 1; F10: 0; F14: 0.5; F18: 0.5; F1C: 0.5),
    (F0: 1; F4: 0.5; F8: 0.5; FC: 0.5; F10: 0.5; F14: 0; F18: 1; F1C: 0),
    (F0: 0.5; F4: 0.5; F8: 0; FC: 0.5; F10: 0; F14: 0; F18: 0.5; F1C: 0));
function dep_004A215C(const V: TVec3; X, Y: Single): TVec3;
function dep_004A27D0(const A, B: TVec3; P, Q: Single): TVec3;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFDFC(X, Y: Single); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFE04(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TL.V00; begin end;
procedure TL.V04; begin end;
procedure TL.V08; begin end;
procedure TL.V0C; begin end;
procedure TL.V10; begin end;
procedure TL.V14; begin end;
procedure TL.V18; begin end;
procedure TL.V1C; begin end;
procedure TL.V20; begin end;
procedure TL.V24; begin end;
procedure TL.V28; begin end;
procedure TL.V2C; begin end;
procedure TL.V30; begin end;
procedure TL.V34; begin end;
procedure TL.V38; begin end;
procedure TL.V3C; begin end;
procedure TL.V40; begin end;
procedure TL.V44; begin end;
procedure TL.V48; begin end;
procedure TL.V4C; begin end;
procedure TL.V50; begin end;
procedure TL.V54(const V: TVec3); begin end;
function TG.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TP.dep_0088CDC4(L: TL; const V: TVec3); begin end;
function TP.dep_0088CB9C(var A, B: Single): Boolean; begin Result := False; end;
procedure TP.dep_0088C730(var D: Single; var M1, M2: TM); begin end;
procedure TP.dep_0088C92C(var D: Single; var M: TM); begin end;
procedure TP.dep_0088CA60(var D: Single; var M: TM); begin end;
function dep_004A215C(const V: TVec3; X, Y: Single): TVec3; begin end;
function dep_004A27D0(const A, B: TVec3; P, Q: Single): TVec3; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFDFC(X, Y: Single); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFE04(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TP.sub_0088D440(A: TA; C: TC);
var T: PR32; TA: Pointer absolute T; Arr: PVecArr; ArrA: Pointer absolute Arr; AA: Pointer absolute A; CA: Pointer absolute C; Dt: Single; DtA: Integer absolute Dt; Sc: Single; ScA: Integer absolute Sc; M1, M2: TM; V: TVec3; I: Integer; K: Byte;
  procedure dep_0088D3C8;
  begin
    if M1[0] = M2[0] then V.X := 0;
  end;
begin
  Dt := F70 - C.F30;
  if FF0 <> nil then K := FF0.F100 else K := F100;
  case K of
    1: T := @ParticleAtlasTexCoords[C.F8 and 3];
  else
    T := Pointer(Integer(@ParticleQuadTexCoords));
  end;
  V := C.F14;
  Arr := FE4.F24;
  Sc := 1;
  for I := 0 to FE4.F8 - 1 do
    Arr^[I] := FE0.dep_004A9D98(I);
  if F90 or (C.F2C <> 0) then
    dep_0088CDC4(FE4, dep_004A215C(A.F18, Dt, C.F2C));
  if F91 or (C.F38 <> 1) then
  begin
    if F91 and dep_0088CB9C(Dt, Sc) then
      Sc := Sc * C.F38
    else
      Sc := C.F38;
    for I := 0 to FE4.F8 - 1 do
      Arr^[I] := dep_004A27D0(Arr^[I], V, Sc, 1);
  end
  else
    FE4.V54(V);
  case F101 of
    0:
      begin
        dep_0088C730(Dt, M1, M2);
        dep_004AFC6C(6);
        dep_004AFCA4(@M1);
        dep_004AFDFC((T^.F0 + T^.F10) * 0.5, (T^.F4 + T^.F14) * 0.5);
        dep_004AFE9C(@V);
        dep_004AFCA4(@M2);
        dep_0088D3C8;
        dep_004AFE04(T);
        dep_004AFE9C(Arr);
        dep_004AFCD4;
      end;
    1:
      begin
        dep_0088C92C(Dt, M1);
        dep_004AFCA4(@M1);
        dep_0088D3C8;
      end;
    2:
      begin
        dep_0088CA60(Dt, M2);
        dep_004AFCA4(@M2);
        dep_0088D3C8;
      end;
    3: dep_0088D3C8;
  end;
end;
end.
