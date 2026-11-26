unit GB007926D0;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TCol4 = record R, G, B, A: Single; end;
TMProc = procedure(X: Single; var Y: Single; Z: Single) of object;
TGLTex = procedure(S, T: Single); stdcall;
TGLRec = record T: TGLTex; end;
TRC = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TCol4; end;
TQ1 = class(TObject) Pad0: array[0..$1C-5] of Byte; F1C: TRC; end;
TGLS = class(TObject)
  procedure dep_0088F0F0(B: Byte); procedure dep_0088FB78(A, B: Byte); procedure dep_0088FC8C(A, B: Integer); procedure dep_0088EF90(B: Byte);
end;
TP1 = packed record Pad0: array[0..$64-1] of Byte; F64: TGLS; Pad1: array[0..$102-$68-1] of Byte; F102: Boolean; end;
T44 = class;
T1C = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TQ1; Pad1: array[0..$44-$1C-1] of Byte; F44: T44;
  procedure dep_004EF810(const P: TP1); function dep_004EFAFC(const P: TP1): Boolean;
end;
T44 = class(TObject) Pad0: array[0..$18-5] of Byte; F18: T1C; end;
T4F = class(TObject) Pad0: array[0..$18-5] of Byte; F18: T1C; end;
T34 = class(TObject) function dep_004F0BE4(X: Integer): T4F; end;
T38 = class(TObject) Pad0: array[0..$34-5] of Byte; F34: T34; function dep_004F20B4(X: Integer): T4F; end;
TFAC = class(TObject) Pad0: array[0..$38-5] of Byte; F38: T38; function dep_008712A8: Integer; end;
TB8 = class(TObject) Pad0: array[0..$A8-5] of Byte; FA8: TRC; procedure dep_00877478(const P: TP1); procedure dep_00877624(const P: TP1); end;
TElem = class(TObject) Pad0: array[0..$A8-5] of Byte; FA8: Integer; FAC: Pointer; end;
TC007C3160 = class(TElem) end;
TB49 = class(TObject) function dep_0078EBD8(X: Integer): Boolean; end;
TP2 = class(TObject) Pad0: array[0..$160-5] of Byte; F160: Integer;
  procedure dep_007BDF6C(A, B, C, D: Single); function dep_007BDF54: Integer; function dep_007BDF28(I: Integer): TElem; function dep_007B049C: TB49;
end;
T890 = class(TObject) procedure dep_00890D00(const V: TVec3); end;
TCC = class(TObject) Pad0: array[0..$64-5] of Byte; F64: Boolean; Pad1: array[0..$A8-$65-1] of Byte; FA8: TMProc; FB0: T890; FB4: T890;
  Pad2: array[0..$10C-$B8-1] of Byte; F10C: Boolean; Pad3: array[0..2] of Byte; F110: Single;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36(const P: TP1); virtual; abstract;
  procedure dep_0059B504(X: Integer);
end;
TX = class(TObject) Pad0: array[0..$A4-5] of Byte; FA4: Boolean; Pad1: array[0..2] of Byte; FA8: Integer; FAC: TFAC; Pad2: array[0..$B8-$B0-1] of Byte; FB8: TB8;
  Pad3: array[0..3] of Byte; FC0: TMProc; FC8: Boolean; Pad4: array[0..2] of Byte; FCC: TCC; FD0, FD4: Single; Pad5: array[0..$E4-$D8-1] of Byte;
  FE4, FE8, FEC, FF0: Single; FF4, FF5: Boolean; Pad6: array[0..1] of Byte; FF8, FFC: Integer; F100, F104: Single;
  procedure dep_00795CC0(X: Single; var Y: Single; Z: Single);
  procedure sub_007926D0(const P1: TP1; P2: TP2; V: TVec3; A, B, C, D: Single);
end;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFD94(P: PVec3); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
function dep_00510674(X: Single): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
var dep_008FBB5C: ^Integer; dep_008FC6BC: PVec3;
implementation
procedure TGLS.dep_0088F0F0(B: Byte); begin end;
procedure TGLS.dep_0088FB78(A, B: Byte); begin end;
procedure TGLS.dep_0088FC8C(A, B: Integer); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure T1C.dep_004EF810(const P: TP1); begin end;
function T1C.dep_004EFAFC(const P: TP1): Boolean; begin Result := False; end;
function T34.dep_004F0BE4(X: Integer): T4F; begin Result := nil; end;
function T38.dep_004F20B4(X: Integer): T4F; begin Result := nil; end;
function TFAC.dep_008712A8: Integer; begin Result := 0; end;
procedure TB8.dep_00877478(const P: TP1); begin end;
procedure TB8.dep_00877624(const P: TP1); begin end;
function TB49.dep_0078EBD8(X: Integer): Boolean; begin Result := False; end;
procedure TP2.dep_007BDF6C(A, B, C, D: Single); begin end;
function TP2.dep_007BDF54: Integer; begin Result := 0; end;
function TP2.dep_007BDF28(I: Integer): TElem; begin Result := nil; end;
function TP2.dep_007B049C: TB49; begin Result := nil; end;
procedure T890.dep_00890D00(const V: TVec3); begin end;
procedure TCC.dep_0059B504(X: Integer); begin end;
procedure TX.dep_00795CC0(X: Single; var Y: Single; Z: Single); begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: PVec3); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function dep_00510674(X: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_007926D0(const P1: TP1; P2: TP2; V: TVec3; A, B, C, D: Single);
var M: TMProc; L1C: T1C; L34, L40, L4C, L58, L64, L70, L7C, L88: TVec3; L98: TCol4; R1, R2: T4F; I, J, K: Integer; Found: Boolean;
begin
  R1 := R1;
  if P1.F102 then Exit;
  if FAC = nil then Exit;
  if not FA4 then Exit;
  if Assigned(FC0) then M := FC0 else M := dep_00795CC0;
  if FF4 then FCC.F110 := FEC / FE4 * D
  else if FF5 then FCC.F110 := FF0 / FE8 * D
  else FCC.F110 := D;
  FCC.F10C := True;
  FCC.FA8 := M;
  R1 := FAC.F38.dep_004F20B4(FA8);
  L34 := dep_004A368C(dep_00510674(A + 90), B / 2);
  L40 := dep_004A368C(dep_00510674(A), C);
  if (P2.F160 < FAC.dep_008712A8) and (P2.F160 >= 0) then R2 := FAC.F38.F34.dep_004F0BE4(P2.F160) else R2 := R1;
  if R2 = nil then Exit;
  L1C := R2.F18;
  L1C.dep_004EF810(P1);
  P1.F64.dep_0088F0F0(2);
  P1.F64.dep_0088F0F0(0);
  P1.F64.dep_0088FB78(6, 7);
  P1.F64.dep_0088FC8C($408, $1602);
  if L1C.F44 <> nil then L98 := L1C.F44.F18.F18.F1C.F18 else L98 := L1C.F18.F1C.F18;
  if FF4 then L98.A := L98.A * FEC / FE4 * D
  else if FF5 then L98.A := L98.A * FF0 / FE8 * D
  else L98.A := L98.A * D;
  dep_004AFCA4(@L98);
  repeat
    for I := 0 to 9 do begin
      L64 := dep_004A2504(V, L34);
      L64 := dep_004A2338(L64, dep_004A368C(L34, I * 2 / 10));
      L70 := dep_004A2338(L64, dep_004A368C(L34, 0.2));
      M(L64.X, L64.Y, -L64.Z);
      M(L70.X, L70.Y, -L70.Z);
      dep_004AFC6C(5);
      dep_004AFD94(dep_008FC6BC);
      TGLTex(dep_008FBB5C^ + 0)((I + 1) / 10, 0);
      dep_004AFE9C(@L70);
      TGLTex(dep_008FBB5C^ + 0)(I / 10, 0);
      dep_004AFE9C(@L64);
      for J := 0 to 9 do begin
        L7C := dep_004A2338(L70, dep_004A368C(L40, 0.1));
        L88 := dep_004A2338(L64, dep_004A368C(L40, 0.1));
        M(L7C.X, L7C.Y, -L7C.Z);
        M(L88.X, L88.Y, -L88.Z);
        TGLTex(dep_008FBB5C^ + 0)((I + 1) / 10, (J + 1) / 10);
        dep_004AFE9C(@L7C);
        TGLTex(dep_008FBB5C^ + 0)(I / 10, (J + 1) / 10);
        dep_004AFE9C(@L88);
        L64 := L88;
        L70 := L7C;
      end;
      dep_004AFCD4;
    end;
  until not L1C.dep_004EFAFC(P1);
  if FC8 then begin
    FB8.dep_00877478(P1);
    P1.F64.dep_0088EF90(2);
    P1.F64.dep_0088FB78(6, 7);
    L98 := FB8.FA8.F18;
    if FF4 then L98.A := L98.A * FEC / FE4 * D
    else if FF5 then L98.A := L98.A * FF0 / FE8 * D
    else L98.A := L98.A * D;
    dep_004AFCA4(@L98);
    dep_004AFC6C(3);
    L64 := dep_004A2504(V, L34);
    L64 := dep_004A2338(L64, dep_004A368C(L34, I * 2 / 10));
    M(L64.X, L64.Y, -L64.Z);
    L70 := L64;
    for I := 0 to 9 do begin
      dep_004AFE9C(@L70);
      L70 := dep_004A2504(L70, dep_004A368C(L34, 0.2));
      M(L70.X, L70.Y, -L70.Z);
    end;
    for J := 0 to 9 do begin
      dep_004AFE9C(@L70);
      L70 := dep_004A2338(L70, dep_004A368C(L40, 0.1));
      M(L70.X, L70.Y, -L70.Z);
    end;
    for I := 0 to 9 do begin
      dep_004AFE9C(@L70);
      L70 := dep_004A2338(L70, dep_004A368C(L34, 0.2));
      M(L70.X, L70.Y, -L70.Z);
    end;
    for J := 0 to 9 do begin
      dep_004AFE9C(@L70);
      L70 := dep_004A2504(L70, dep_004A368C(L40, 0.1));
      M(L70.X, L70.Y, -L70.Z);
    end;
    dep_004AFE9C(@L64);
    dep_004AFCD4;
    FB8.dep_00877624(P1);
  end;
  with FCC do begin
    if not F64 then Exit;
    if FF4 then F110 := FEC / FE4 * D
    else if FF5 then F110 := FF0 / FE8 * D
    else F110 := D;
  end;
  FCC.F10C := True;
  if (F104 <= 0) or (F100 <= 0) then FCC.dep_0059B504(FFC)
  else begin
    Found := False;
    P2.dep_007BDF6C(V.X, V.Z, F104, F100);
    for K := 0 to P2.dep_007BDF54 - 1 do
      if (P2.dep_007BDF28(K) is TC007C3160) and (P2.dep_007BDF28(K).FAC <> nil) and P2.dep_007B049C.dep_0078EBD8(P2.dep_007BDF28(K).FA8) then begin
        Found := True;
        Break;
      end;
    if Found then FCC.dep_0059B504(FF8) else FCC.dep_0059B504(FFC);
  end;
  L58 := dep_004A368C(dep_00510674(A + 180), FD4);
  L4C := dep_004A368C(dep_00510674(A + 180), FD0 + FD4);
  FCC.FB0.dep_00890D00(dep_004A2338(V, L58));
  FCC.FB4.dep_00890D00(dep_004A2338(V, L4C));
  FCC.V36(P1);
end;
end.
