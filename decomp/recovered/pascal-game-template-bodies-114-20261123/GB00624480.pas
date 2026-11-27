unit GB00624480;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TC0 = class(TObject) function dep_00872DBC: Single; end;
TNode = class(TObject) procedure dep_00890D28(var V: TVec3);
  procedure dep_00890D00(const V: TVec3);
  procedure dep_00890C7C(const V: TVec3); end;
TTer = class(TObject)
  function dep_0080FFE0(X, Z: Single): Single;
  function dep_00811F68(A, B, C, D: Single): Single;
  procedure dep_00811284(var R: TVec3; X, Z: Single);
end;
TOwnBase = class(TObject)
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
  procedure V16; 
  virtual;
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
  procedure V41(N: TNode); virtual;
end;
TOwn = class(TOwnBase) Pad0: array[0..$44-5] of Byte; F44, F48, F4C: TNode;
  procedure dep_007CA310(I: Integer);
end;
TBase = class(TObject)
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
  procedure V13(var Dt: Double); virtual;
end;
TXThrowBehaviour = class(TBase)
  Pad0: array[0..$14-5] of Byte; F14: Single; Pad1: array[0..3] of Byte; F1C, F20: Single; Pad2: array[0..3] of Byte; F28: TVec3;
  F34, F38, F3C, F40, F44: Single; F48, F49, F4A: Boolean; Pad3: Byte; F4C, F50, F54: Single; F58, F59, F5A: Boolean;
  Pad4: array[0..$68-$5B-1] of Byte; F68: Integer; F6C: Pointer; F70, F74: Single; F78: Boolean;
  function dep_004CC5C8: TOwn;
  procedure dep_00620640(B: Boolean);
  procedure V13(var Dt: Double); override;
end;
PSelf = ^TXThrowBehaviour;
function dep_00872CE4: TC0;
function dep_004A698C(X: Single): Integer;
procedure dep_004A328C(var V: TVec3);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3;
procedure dep_004A3A84(var A: TVec3; const B: TVec3; S: Single);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
function dep_004A69FC(X: Single): Single;
function dep_007101F8(W: TObject): TTer;
var
  dep_008FC414: ^TObject;
  dep_008FCB10: PSelf;
  dep_008FBBD4: ^Boolean;
  dep_008FC6BC: PVec3;
implementation
function TC0.dep_00872DBC: Single; begin Result := 0; end;
procedure TNode.dep_00890D28(var V: TVec3); begin end;
procedure TNode.dep_00890D00(const V: TVec3); begin end;
procedure TNode.dep_00890C7C(const V: TVec3); begin end;
function TTer.dep_0080FFE0(X, Z: Single): Single; begin Result := 0; end;
function TTer.dep_00811F68(A, B, C, D: Single): Single; begin Result := 0; end;
procedure TTer.dep_00811284(var R: TVec3; X, Z: Single); begin end;
procedure TOwnBase.V00; begin end; procedure TOwnBase.V01; begin end; procedure TOwnBase.V02; begin end; procedure TOwnBase.V03; begin end; procedure TOwnBase.V04; begin end; procedure TOwnBase.V05; begin end; procedure TOwnBase.V06; begin end; procedure TOwnBase.V07; begin end; procedure TOwnBase.V08; begin end; procedure TOwnBase.V09; begin end; procedure TOwnBase.V10; begin end; 
  procedure TOwnBase.V11; begin end; procedure TOwnBase.V12; begin end; procedure TOwnBase.V13; begin end; procedure TOwnBase.V14; begin end; procedure TOwnBase.V15; begin end; procedure TOwnBase.V16; begin end; procedure TOwnBase.V17; begin end; procedure TOwnBase.V18; begin end; procedure TOwnBase.V19; begin end; procedure TOwnBase.V20; begin end; procedure TOwnBase.V21; begin end; 
  procedure TOwnBase.V22; begin end; procedure TOwnBase.V23; begin end; procedure TOwnBase.V24; begin end; procedure TOwnBase.V25; begin end; procedure TOwnBase.V26; begin end; procedure TOwnBase.V27; begin end; procedure TOwnBase.V28; begin end; procedure TOwnBase.V29; begin end; procedure TOwnBase.V30; begin end; procedure TOwnBase.V31; begin end; procedure TOwnBase.V32; begin end; 
  procedure TOwnBase.V33; begin end; procedure TOwnBase.V34; begin end; procedure TOwnBase.V35; begin end; procedure TOwnBase.V36; begin end; procedure TOwnBase.V37; begin end; procedure TOwnBase.V38; begin end; procedure TOwnBase.V39; begin end; procedure TOwnBase.V40; begin end; 
procedure TOwnBase.V41(N: TNode); begin end;
procedure TOwn.dep_007CA310(I: Integer); begin end;
procedure TBase.V00; begin end; procedure TBase.V01; begin end; procedure TBase.V02; begin end; procedure TBase.V03; begin end; procedure TBase.V04; begin end; procedure TBase.V05; begin end; procedure TBase.V06; begin end; procedure TBase.V07; begin end; procedure TBase.V08; begin end; procedure TBase.V09; begin end; procedure TBase.V10; begin end; procedure TBase.V11; begin end; 
  procedure TBase.V12; begin end; 
procedure TBase.V13(var Dt: Double); begin end;
function TXThrowBehaviour.dep_004CC5C8: TOwn; begin Result := nil; end;
procedure TXThrowBehaviour.dep_00620640(B: Boolean); begin end;
function dep_00872CE4: TC0; begin Result := nil; end;
function dep_004A698C(X: Single): Integer; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A: TVec3; var B: TVec3): TVec3; begin end;
procedure dep_004A3A84(var A: TVec3; const B: TVec3; S: Single); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function dep_004A69FC(X: Single): Single; begin Result := 0; end;
function dep_007101F8(W: TObject): TTer; begin Result := nil; end;
procedure TXThrowBehaviour.V13(var Dt: Double);
var L00, L04, L08, L0C, L10, L14, L18, L1C, L20, L24, L28, L2C, L30, L34, L38: Single; B3C: Boolean;
  L40, L44, L48, L4C, L50: Single; V54, V60, V6C, V78, V84, V90: TVec3; Flag: Boolean; O: TOwn;
begin
  if not F49 then Exit;
  B3C := True;
  F34 := F34 + dep_00872CE4.dep_00872DBC * Dt / F38;
  if F34 <= 1 then Exit;
  O := dep_004CC5C8;
  if not F58 then Exit;
  L20 := dep_004A698C(F34) * F38;
  V84 := F28;
  V84.Y := 0;
  dep_004A328C(V84);
  L34 := F50 - F54 * L20 / 2;
  if L34 < 0 then L34 := 0;
  O.F44.dep_00890D28(V90);
  L40 := F50;
  O.F44.dep_00890D28(V6C);
  V6C := dep_004A2338(V6C, dep_004A368C(V84, L34 * L20));
  L14 := dep_007101F8(dep_008FC414^).dep_0080FFE0(V6C.X, -V6C.Z) + F4C;
  if F78 then begin
    L50 := dep_007101F8(dep_008FC414^).dep_00811F68(V6C.X, L14, V6C.Z, F4C);
    if L50 > L14 then L14 := L50;
  end;
  if F59 and (F50 > 0) then F50 := F50 - F54 * L20;
  if F50 < 0.01 then F50 := 0;
  L08 := Sqr(F50) / 2;
  L18 := Sqr(F14) / 2;
  if F70 > 0 then begin
    if F50 > 0 then begin
      L10 := ArcTan(Abs(F14 / F50));
      L2C := Cos(L10);
      L30 := Sin(L10);
      L30 := 1;
    end else begin
      L2C := 0;
      L30 := 1;
    end;
    L00 := (1 - L30 * F70) * L18;
    L0C := (1 - L2C * F70) * L08;
    if L0C < 0.01 then L0C := 0;
    if L00 < 0.01 then L00 := 0;
    F14 := Sqrt(2 * L00);
    F50 := Sqrt(2 * L0C);
    F70 := -1;
  end;
  if (L08 > 1E-6) or (L18 > 1E-6) then begin
    B3C := False;
    L1C := F3C * F20;
    L38 := F14 - F3C * L20;
    L34 := (L38 - F14) / 2 + F14;
    if F59 then begin
      L38 := L38 - F1C * L20;
      L34 := (L38 - F14) / 2 + F14;
    end;
    L28 := L20;
    if L34 * L20 + F20 >= L14 then begin
      F20 := L34 * L20 + F20;
      F14 := F14 - F3C * L20;
      if F59 then F14 := F14 - F1C * L20;
    end else begin
      L44 := F3C / 2;
      L48 := -F14;
      L4C := -(F20 - L14);
      L50 := Sqr(L48) - 4 * L44 * L4C;
      if L50 >= 0 then L28 := (Sqrt(L50) + -L48) / (2 * L44)
      else L28 := 0;
      L34 := L40 - F54 * L28 / 2;
      if L34 < 0 then L34 := 0;
      V6C := dep_004A2338(V90, dep_004A368C(V84, L34 * L28));
      F14 := F14 - F3C * L28;
      if F59 then F14 := F14 - F1C * L28;
      if F68 <> 0 then begin
        dep_008FCB10^ := Self;
        dep_008FBBD4^ := F59;
        O.dep_007CA310(F68);
      end;
      dep_007101F8(dep_008FC414^).dep_00811284(V78, V6C.X, -V6C.Z);
      if F50 > 0 then begin
        L10 := ArcTan(Abs(F14 / F50));
        L2C := Cos(L10);
        L30 := Sin(L10);
        L30 := 1;
      end else begin
        L2C := 0;
        L30 := 1;
      end;
      F20 := L14;
      L04 := F3C * F20;
      L00 := L18 + L1C - L04;
      L00 := (1 - L30 * F40) * L00;
      L0C := (1 - L2C * F40) * L08;
      if L0C < 0.01 then L0C := 0;
      if L00 < 0.01 then L00 := 0;
      F14 := Sqrt(2 * L00);
      F50 := Sqrt(2 * L0C);
      if L00 > 0.001 then F54 := F50 / F14 * F74 * ((F3C + F1C) / 2)
      else F50 := 0;
      F59 := True;
    end;
  end;
  V6C.Y := F20;
  O.F44.dep_00890C7C(V6C);
  Flag := True;
  Flag := Flag;
  if F48 and (F50 > 0) then begin
    if not F5A then begin
      B3C := False;
      V60 := dep_004A2A60(F28, dep_008FC6BC^);
      dep_004A328C(V60);
      L10 := F44 * L20;
      O.F48.dep_00890D28(V54);
      dep_004A3A84(V54, V60, L10);
      O.F48.dep_00890D00(V54);
      O.F4C.dep_00890D28(V54);
      dep_004A3A84(V54, V60, L10);
      O.F4C.dep_00890D00(V54);
      Flag := False;
    end else begin
      V54 := dep_004A2504(V90, V6C);
      if dep_004A31FC(V54) > 1E-6 then begin
        dep_004A328C(V54);
        O.F4C.dep_00890D00(V54);
        V60 := dep_004A2A60(F28, dep_008FC6BC^);
        dep_004A328C(V60);
        O.F48.dep_00890D00(dep_004A2A60(V54, V60));
        Flag := False;
      end;
    end;
  end;
  if Flag then O.V41(O.F44);
  L24 := dep_004A69FC(F34);
  F34 := L24;
  F34 := (L20 - L28) / F38 + F34;
  if B3C then begin
    dep_00620640(False);
    if F6C <> nil then O.dep_007CA310(Integer(F6C));
    if F4A then Free;
  end;
end;

end.
