unit GB00793204;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TCol4 = record R, G, B, A: Single; end;
TMProc = procedure(X: Single; var Y: Single; Z: Single) of object;
TGLTex = procedure(S, T: Single); stdcall;
TBArr = array[0..100000] of Boolean;
PBArr = ^TBArr;
TRows = array[0..100000] of PBArr;
PRows = ^TRows;
TRC = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TCol4; end;
TQ1 = class(TObject) Pad0: array[0..$1C-5] of Byte; F1C: TRC; end;
TGLS = class(TObject)
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088EF90(B: Byte);
end;
TP1 = packed record Pad0: array[0..$64-1] of Byte; F64: TGLS; Pad1: array[0..$102-$68-1] of Byte; F102: Boolean; end;
T44 = class;
T1C = class(TObject) Pad0: array[0..$18-5] of Byte; F18: TQ1; Pad1: array[0..$44-$1C-1] of Byte; F44: T44;
  procedure dep_004EF810(const P: TP1);
  function dep_004EFAFC(const P: TP1): Boolean;
end;
T44 = class(TObject) Pad0: array[0..$18-5] of Byte; F18: T1C; end;
T4F = class(TObject) Pad0: array[0..$18-5] of Byte; F18: T1C; end;
T34 = class(TObject) function dep_004F0BE4(X: Integer): T4F; end;
T38 = class(TObject) Pad0: array[0..$34-5] of Byte; F34: T34;
  function dep_004F20B4(X: Integer): T4F; end;
TFAC = class(TObject) Pad0: array[0..$38-5] of Byte; F38: T38;
  function dep_008712A8: Integer; end;
TB8 = class(TObject) Pad0: array[0..$A8-5] of Byte; FA8: TRC;
  procedure dep_00877478(const P: TP1);
  procedure dep_00877624(const P: TP1); end;
TElem = class(TObject) Pad0: array[0..$A8-5] of Byte; FA8: Integer; FAC: Pointer; end;
TC007C3160 = class(TElem) end;
TB49 = class(TObject) function dep_0078EBD8(X: Integer): Boolean; end;
TFrm = class(TObject) F4, F8: Single;
  function dep_0074B74C: TVec3;
  function dep_0074B764: TVec3; end;
TQuad = class(TObject) Pad0: array[0..$10-5] of Byte; F10: TVec3; F1C: TFrm; end;
TSCC = class(TObject) Pad0: array[0..$15C-5] of Byte; F15C, F160, F164: TQuad; end;
TSub = class(TObject) Pad0: array[0..$CC-5] of Byte; FCC: TSCC; end;
T14 = class(TObject) Pad0: array[0..$10-5] of Byte; F10: Integer; F14: Integer; F18: Integer; Pad1: array[0..$60-$1C-1] of Byte; F60: Boolean;
  function dep_007C2238(X: Integer): Integer;
end;
TP2 = class(TObject) Pad0: array[0..$14-5] of Byte; F14: T14; Pad1: array[0..$64-$18-1] of Byte; F64: TVec3; Pad2: array[0..$88-$70-1] of Byte; F88, F8C: Single;
  Pad3: array[0..$9C-$90-1] of Byte; F9C: Single; Pad4: array[0..$160-$A0-1] of Byte; F160: Integer;
  procedure dep_007BDF6C(A, B, C, D: Single);
  function dep_007BDF54: Integer;
  function dep_007BDF28(I: Integer): TElem;
  function dep_007B049C: TB49;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TSub;
  function dep_007B5424: Integer;
  procedure dep_007B52EC(I: Integer; var V: TVec3);
  procedure dep_007B5364(I: Integer; var S: Single);
  procedure dep_007B53C0(I: Integer; var N: Integer);
end;
TItem = class(TObject) F4: TP2; F8: Integer; Pad0: array[0..$14-$C-1] of Byte; F14, F20: TVec3; Pad1: Byte; F2D: Boolean; Pad2: array[0..1] of Byte; F30, F34: Single; F38: Integer;
  F3C: TVec3; F48: TVec3; Pad3: array[0..$64-$54-1] of Byte; F64: Boolean; Pad4: array[0..2] of Byte; F68: Single; F6C: PRows;
end;
TFA0 = class(TObject) Pad0: array[0..$C-5] of Byte; FC: Integer;
  function dep_0079AC88(I: Integer): TItem; end;
T890 = class(TObject) procedure dep_00890D00(const V: TVec3); end;
TCC0 = class(TObject)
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
end;
TCC = class(TCC0) Pad0: array[0..$64-5] of Byte; F64: Boolean; Pad1: array[0..$A8-$65-1] of Byte; FA8: TMProc; FB0: T890; FB4: T890;
  Pad2: array[0..$F0-$B8-1] of Byte; FF0: Boolean; Pad5: array[0..2] of Byte; FF4: Single; Pad6: array[0..$10C-$F8-1] of Byte; F10C: Boolean; Pad3: array[0..2] of Byte; F110: Single;
  procedure V36(const P: TP1); override;
  procedure dep_0059B504(X: Integer);
end;
TX = class(TObject) Pad0: array[0..$A0-5] of Byte; FA0: TFA0; FA4, FA5: Boolean; Pad1: array[0..1] of Byte; FA8: Integer; FAC: TFAC; FB0: T4F; Pad2: array[0..3] of Byte; FB8: TB8;
  Pad3: array[0..3] of Byte; FC0: TMProc; FC8: Boolean; Pad4: array[0..2] of Byte; FCC: TCC; FD0, FD4: Single; FD8: TCC; FDC, FE0: Single;
  FE4, FE8, FEC, FF0: Single; FF4, FF5, FF6, FF7: Boolean; FF8, FFC: Integer; F100, F104, F108: Single; F10C, F10D: Boolean;
  procedure dep_00795CC0(X: Single; var Y: Single; Z: Single);
  procedure dep_007926D0(const P1: TP1; P2: TP2; V: TVec3; A, B, C, D: Single);
  procedure sub_00793204(const P1: TP1);
end;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFD94(P: PVec3); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3264(const V: TVec3): Single;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_00510528(const A, B: TVec3): TVec3;
var dep_008FBB5C: ^Integer; dep_008FC6BC: PVec3;

implementation
procedure TGLS.dep_0088F0F0(B: Byte); begin end;
procedure TGLS.dep_0088FB78(A, B: Byte); begin end;
procedure TGLS.dep_0088FC8C(A, B: Integer); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure T1C.dep_004EF810(const P: TP1); begin end;
function T1C.dep_004EFAFC(const P: TP1): Boolean; begin end;
function T34.dep_004F0BE4(X: Integer): T4F; begin end;
function T38.dep_004F20B4(X: Integer): T4F; begin end;
function TFAC.dep_008712A8: Integer; begin end;
procedure TB8.dep_00877478(const P: TP1); begin end;
procedure TB8.dep_00877624(const P: TP1); begin end;
function TB49.dep_0078EBD8(X: Integer): Boolean; begin end;
function TFrm.dep_0074B74C: TVec3; begin end;
function TFrm.dep_0074B764: TVec3; begin end;
function T14.dep_007C2238(X: Integer): Integer; begin end;
procedure TP2.dep_007BDF6C(A, B, C, D: Single); begin end;
function TP2.dep_007BDF54: Integer; begin end;
function TP2.dep_007BDF28(I: Integer): TElem; begin end;
function TP2.dep_007B049C: TB49; begin end;
function TP2.dep_007B1F4C: Integer; begin end;
function TP2.dep_007B1D58(I: Integer): TSub; begin end;
function TP2.dep_007B5424: Integer; begin end;
procedure TP2.dep_007B52EC(I: Integer; var V: TVec3); begin end;
procedure TP2.dep_007B5364(I: Integer; var S: Single); begin end;
procedure TP2.dep_007B53C0(I: Integer; var N: Integer); begin end;
function TFA0.dep_0079AC88(I: Integer): TItem; begin end;
procedure T890.dep_00890D00(const V: TVec3); begin end;
procedure TCC.dep_0059B504(X: Integer); begin end;
procedure TCC.V36(const P: TP1); begin end;
procedure TX.dep_00795CC0(X: Single; var Y: Single; Z: Single); begin end;
procedure TX.dep_007926D0(const P1: TP1; P2: TP2; V: TVec3; A, B, C, D: Single); begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFD94(P: PVec3); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3264(const V: TVec3): Single; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin end;
function dep_004A67B8(X: Single): Single; begin end;
function dep_004A6520(X: Single): Single; begin end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_00793204(const P1: TP1);
var X4: record A: Integer; end; O: T4F; M: TMProc; J, K, L: Integer; L1C: T1C; L20: T4F; B: Boolean; S28, S2C, S30: Single; N34, Cnt: Integer;
  V48, V54, V60, V6C, V78, V84, V90, V9C: TVec3; VA8, VB4, VC0: TVec3; VCC: TVec3; VD8: TVec3; C4: TCol4;
  I, C, JJ: Integer; Q: TQuad;
begin
  if P1.F102 then Exit;
  if FAC = nil then Exit;
  if not FA4 then Exit;
  if Assigned(FC0) then M := FC0 else M := dep_00795CC0;
  if not FF7 then begin
    if FF4 then FCC.F110 := FEC / FE4
    else if FF5 then FCC.F110 := FF0 / FE8;
    FCC.F10C := FF4;
    FCC.FA8 := M;
    L20 := FAC.F38.dep_004F20B4(FA8);
    for I := 0 to FA0.FC - 1 do begin
      V48 := dep_004A368C(FA0.dep_0079AC88(I).F20, FA0.dep_0079AC88(I).F30 / 2);
      V54 := dep_004A368C(FA0.dep_0079AC88(I).F3C, FA0.dep_0079AC88(I).F34);
      if (FA0.dep_0079AC88(I).F4.F160 < FAC.dep_008712A8) and (FA0.dep_0079AC88(I).F4.F160 >= 0) then O := FAC.F38.F34.dep_004F0BE4(FA0.dep_0079AC88(I).F4.F160) else O := L20;
      if O <> nil then begin
        L1C := O.F18;
        L1C.dep_004EF810(P1);
        Cnt := FA0.dep_0079AC88(I).F8;
        C := FA0.dep_0079AC88(I).F38;
        if FF4 or FF5 then begin
          P1.F64.dep_0088F0F0(2);
          P1.F64.dep_0088F0F0(0);
          P1.F64.dep_0088FB78(6, 7);
          P1.F64.dep_0088FC8C($408, $1602);
          if L1C.F44 <> nil then C4 := L1C.F44.F18.F18.F1C.F18 else C4 := L1C.F18.F1C.F18;
          if FF4 then C4.A := C4.A * FEC / FE4 else C4.A := C4.A * FF0 / FE8;
          dep_004AFCA4(@C4);
        end;
        repeat
          if FA0.dep_0079AC88(I).F2D then begin
            for J := 0 to FA0.dep_0079AC88(I).F4.dep_007B1F4C - 1 do begin
              if FA5 then Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F164
              else if FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F160 <> nil then Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F160
              else Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F15C;
              if Q <> nil then begin
                VCC := Q.F10;
                dep_004AFC6C(5);
                dep_004AFD94(dep_008FC6BC);
                V78 := dep_004A2338(Q.F10, dep_004A368C(Q.F1C.dep_0074B74C, Q.F1C.F4 * 0.5));
                V78 := dep_004A2504(V78, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8 * 0.5));
                V84 := dep_004A2504(V78, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8));
                V90 := dep_004A2504(V84, dep_004A368C(Q.F1C.dep_0074B74C, Q.F1C.F4));
                V9C := dep_004A2338(V90, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8));
                if FA0.dep_0079AC88(I).F64 then begin
                  V78.Y := FA0.dep_0079AC88(I).F68;
                  V84.Y := FA0.dep_0079AC88(I).F68;
                  V90.Y := FA0.dep_0079AC88(I).F68;
                  V9C.Y := FA0.dep_0079AC88(I).F68;
                end else begin
                  M(V78.X, V78.Y, -V78.Z);
                  M(V84.X, V84.Y, -V84.Z);
                  M(V90.X, V90.Y, -V90.Z);
                  M(V9C.X, V9C.Y, -V9C.Z);
                end;
                TGLTex(dep_008FBB5C^ + 0)(0, 1); dep_004AFE9C(@V84);
                TGLTex(dep_008FBB5C^ + 0)(0, 0); dep_004AFE9C(@V78);
                TGLTex(dep_008FBB5C^ + 0)(1, 1); dep_004AFE9C(@V90);
                TGLTex(dep_008FBB5C^ + 0)(1, 0); dep_004AFE9C(@V9C);
                dep_004AFCD4;
              end;
            end;
          end else begin
            if F10D then dep_004AFC6C(4);
            for K := 0 to Cnt - 1 do begin
              V78 := dep_004A2504(FA0.dep_0079AC88(I).F14, V48);
              V78 := dep_004A2338(V78, dep_004A368C(V48, K * 2 / Cnt));
              V84 := dep_004A2338(V78, dep_004A368C(V48, 2 / Cnt));
              if FA0.dep_0079AC88(I).F64 then begin
                V78.Y := FA0.dep_0079AC88(I).F68;
                V84.Y := FA0.dep_0079AC88(I).F68;
              end else begin
                M(V78.X, V78.Y, -V78.Z);
                M(V84.X, V84.Y, -V84.Z);
              end;
              if not F10D then dep_004AFC6C(5);
              dep_004AFD94(dep_008FC6BC);
              if not F10D then begin
                TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt, 0); dep_004AFE9C(@V84);
                TGLTex(dep_008FBB5C^ + 0)(K / Cnt, 0); dep_004AFE9C(@V78);
              end;
              for L := 0 to C - 1 do begin

                V90 := dep_004A2338(V84, dep_004A368C(V54, 1 / C));
                V9C := dep_004A2338(V78, dep_004A368C(V54, 1 / C));
                if FA0.dep_0079AC88(I).F64 then begin
                  V90.Y := FA0.dep_0079AC88(I).F68;
                  V9C.Y := FA0.dep_0079AC88(I).F68;
                end else begin
                  M(V90.X, V90.Y, -V90.Z);
                  M(V9C.X, V9C.Y, -V9C.Z);
                end;
                if not F10D then begin
                  TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt, (L + 1) / C); dep_004AFE9C(@V90);
                  TGLTex(dep_008FBB5C^ + 0)(K / Cnt, (L + 1) / C); dep_004AFE9C(@V9C);
                end else if FA0.dep_0079AC88(I).F6C^[L]^[K] then begin
                  TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt, L / C); dep_004AFE9C(@V84);
                  TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt, (L + 1) / C); dep_004AFE9C(@V90);
                  TGLTex(dep_008FBB5C^ + 0)(K / Cnt, L / C); dep_004AFE9C(@V78);
                  TGLTex(dep_008FBB5C^ + 0)(K / Cnt, (L + 1) / C); dep_004AFE9C(@V9C);
                  TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt, (L + 1) / C); dep_004AFE9C(@V90);
                  TGLTex(dep_008FBB5C^ + 0)(K / Cnt, L / C); dep_004AFE9C(@V78);
                end;
                V78 := V9C;
                V84 := V90;
              end;
              if not F10D then dep_004AFCD4;
            end;
            if F10D then dep_004AFCD4;
          end;

        until not L1C.dep_004EFAFC(P1);
        if FB0 <> nil then begin
          FB0.F18.dep_004EF810(P1);
          if FF4 or FF5 then begin
            P1.F64.dep_0088F0F0(2);
            P1.F64.dep_0088F0F0(0);
            P1.F64.dep_0088FB78(6, 7);
            P1.F64.dep_0088FC8C($408, $1602);
            if FB0.F18.F44 <> nil then C4 := FB0.F18.F44.F18.F18.F1C.F18 else C4 := FB0.F18.F18.F1C.F18;
            if FF4 then C4.A := C4.A * FEC / FE4 else C4.A := C4.A * FF0 / FE8;
            dep_004AFCA4(@C4);
          end;
          repeat
          if FA0.dep_0079AC88(I).F2D then begin
            for J := 0 to FA0.dep_0079AC88(I).F4.dep_007B1F4C - 1 do begin
              if FA5 then Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F164
              else if FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F160 <> nil then Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F160
              else Q := FA0.dep_0079AC88(I).F4.dep_007B1D58(J).FCC.F15C;
              if Q <> nil then begin
                VCC := Q.F10;
                dep_004AFC6C(5);
                dep_004AFD94(dep_008FC6BC);
                V78 := dep_004A2338(Q.F10, dep_004A368C(Q.F1C.dep_0074B74C, Q.F1C.F4 * 0.5));
                V78 := dep_004A2504(V78, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8 * 0.5));
                V84 := dep_004A2504(V78, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8));
                V90 := dep_004A2504(V84, dep_004A368C(Q.F1C.dep_0074B74C, Q.F1C.F4));
                V9C := dep_004A2338(V90, dep_004A368C(Q.F1C.dep_0074B764, Q.F1C.F8));
                if FA0.dep_0079AC88(I).F64 then begin
                  V78.Y := FA0.dep_0079AC88(I).F68;
                  V84.Y := FA0.dep_0079AC88(I).F68;
                  V90.Y := FA0.dep_0079AC88(I).F68;
                  V9C.Y := FA0.dep_0079AC88(I).F68;
                end else begin
                  M(V78.X, V78.Y, -V78.Z);
                  M(V84.X, V84.Y, -V84.Z);
                  M(V90.X, V90.Y, -V90.Z);
                  M(V9C.X, V9C.Y, -V9C.Z);
                end;
                TGLTex(dep_008FBB5C^ + 0)(0, 1); dep_004AFE9C(@V84);
                TGLTex(dep_008FBB5C^ + 0)(0, 0); dep_004AFE9C(@V78);
                TGLTex(dep_008FBB5C^ + 0)(1, 1); dep_004AFE9C(@V90);
                TGLTex(dep_008FBB5C^ + 0)(1, 0); dep_004AFE9C(@V9C);
                dep_004AFCD4;
              end;
            end;
          end else begin
            if F10D then dep_004AFC6C(4);
            for K := 0 to Cnt - 1 do begin
              V78 := dep_004A2504(FA0.dep_0079AC88(I).F14, V48);
              V78 := dep_004A2338(V78, dep_004A368C(V48, K * 2 / Cnt));
              V84 := dep_004A2338(V78, dep_004A368C(V48, 2 / Cnt));
              if FA0.dep_0079AC88(I).F64 then begin
                V78.Y := FA0.dep_0079AC88(I).F68;
                V84.Y := FA0.dep_0079AC88(I).F68;
              end else begin
                M(V78.X, V78.Y, -V78.Z);
                M(V84.X, V84.Y, -V84.Z);
              end;
              if not F10D then dep_004AFC6C(5);
              dep_004AFD94(dep_008FC6BC);
              if not F10D then begin
                TGLTex(dep_008FBB5C^ + 0)(FA0.dep_0079AC88(I).F8 * ((K + 1) / Cnt), 0); dep_004AFE9C(@V84);
                TGLTex(dep_008FBB5C^ + 0)(FA0.dep_0079AC88(I).F8 * (K / Cnt), 0); dep_004AFE9C(@V78);
              end;
              for L := 0 to C - 1 do begin

                V90 := dep_004A2338(V84, dep_004A368C(V54, 1 / C));
                V9C := dep_004A2338(V78, dep_004A368C(V54, 1 / C));
                if FA0.dep_0079AC88(I).F64 then begin
                  V90.Y := FA0.dep_0079AC88(I).F68;
                  V9C.Y := FA0.dep_0079AC88(I).F68;
                end else begin
                  M(V90.X, V90.Y, -V90.Z);
                  M(V9C.X, V9C.Y, -V9C.Z);
                end;
                if FA0.dep_0079AC88(I).F4.F14.F60 then begin
                  S2C := 1;
                  S30 := 1;
                end else begin
                  S2C := FA0.dep_0079AC88(I).F8;
                  S30 := FA0.dep_0079AC88(I).F38;
                end;
                if not F10D then begin
                  TGLTex(dep_008FBB5C^ + 0)((K + 1) / Cnt * S2C, (L + 1) / C * S30); dep_004AFE9C(@V90);
                  TGLTex(dep_008FBB5C^ + 0)(K / Cnt * S2C, (L + 1) / C * S30); dep_004AFE9C(@V9C);
                end else if FA0.dep_0079AC88(I).F6C^[L]^[K] then begin
                  TGLTex(dep_008FBB5C^ + 0)(1, 0); dep_004AFE9C(@V84);
                  TGLTex(dep_008FBB5C^ + 0)(0, 0); dep_004AFE9C(@V78);
                  TGLTex(dep_008FBB5C^ + 0)(1, 1); dep_004AFE9C(@V90);
                  TGLTex(dep_008FBB5C^ + 0)(0, 1); dep_004AFE9C(@V9C);
                  TGLTex(dep_008FBB5C^ + 0)(0, 0); dep_004AFE9C(@V78);
                  TGLTex(dep_008FBB5C^ + 0)(1, 1); dep_004AFE9C(@V90);
                end;
                V78 := V9C;
                V84 := V90;
              end;
              if not F10D then dep_004AFCD4;
            end;
            if F10D then dep_004AFCD4;
          end;

          until not FB0.F18.dep_004EFAFC(P1);
        end;
        if F10C and not F10D then begin
          if FF4 then FCC.F110 := FEC / FE4
          else if FF5 then FCC.F110 := FF0 / FE8;
          FCC.F10C := FF4 or FF5;
          FCC.dep_0059B504(FFC);
          if FA0.dep_0079AC88(I).F64 then begin
            V78 := FA0.dep_0079AC88(I).F4.F64;
            V78.Y := FA0.dep_0079AC88(I).F68;
            V84 := FA0.dep_0079AC88(I).F14;
            V84.Y := FA0.dep_0079AC88(I).F68;
          end else begin
            V78 := FA0.dep_0079AC88(I).F4.F64;
            V78.Y := 0;
            V84 := FA0.dep_0079AC88(I).F14;
            V84.Y := 0;
          end;
          if dep_004A3264(dep_004A2504(V78, V84)) > 0.02 then
            dep_007926D0(P1, FA0.dep_0079AC88(I).F4, FA0.dep_0079AC88(I).F4.F64, FA0.dep_0079AC88(I).F4.F9C, FA0.dep_0079AC88(I).F4.F14.F10 * FA0.dep_0079AC88(I).F4.F88, FA0.dep_0079AC88(I).F4.F14.F18 * FA0.dep_0079AC88(I).F4.F8C, 0.3);
          if FA0.dep_0079AC88(I).F4.dep_007B5424 > 0 then begin
            for JJ := 0 to FA0.dep_0079AC88(I).F4.dep_007B5424 - 2 do begin
              FA0.dep_0079AC88(I).F4.dep_007B52EC(JJ, VCC);
              FA0.dep_0079AC88(I).F4.dep_007B5364(JJ, S28);
              FA0.dep_0079AC88(I).F4.dep_007B53C0(JJ, N34);
              dep_007926D0(P1, FA0.dep_0079AC88(I).F4, VCC, S28, FA0.dep_0079AC88(I).F4.F88 * N34, FA0.dep_0079AC88(I).F4.F14.dep_007C2238(N34) * FA0.dep_0079AC88(I).F4.F8C, (JJ + 1) * 0.7 / FA0.dep_0079AC88(I).F4.dep_007B5424 + 0.3);
            end;
            if FA0.dep_0079AC88(I).F64 then begin
              FA0.dep_0079AC88(I).F4.dep_007B52EC(FA0.dep_0079AC88(I).F4.dep_007B5424 - 1, V78);
              V78.Y := FA0.dep_0079AC88(I).F68;
              V84 := FA0.dep_0079AC88(I).F14;
              V84.Y := FA0.dep_0079AC88(I).F68;
            end else begin
              FA0.dep_0079AC88(I).F4.dep_007B52EC(FA0.dep_0079AC88(I).F4.dep_007B5424 - 1, V78);
              V78.Y := 0;
              V84 := FA0.dep_0079AC88(I).F14;
              V84.Y := 0;
            end;
            if dep_004A3264(dep_004A2504(V78, V84)) > 0.02 then begin
              VCC := V78;
              FA0.dep_0079AC88(I).F4.dep_007B5364(FA0.dep_0079AC88(I).F4.dep_007B5424 - 1, S28);
              FA0.dep_0079AC88(I).F4.dep_007B53C0(FA0.dep_0079AC88(I).F4.dep_007B5424 - 1, N34);
              dep_007926D0(P1, FA0.dep_0079AC88(I).F4, VCC, S28, FA0.dep_0079AC88(I).F4.F88 * N34, FA0.dep_0079AC88(I).F4.F14.dep_007C2238(N34) * FA0.dep_0079AC88(I).F4.F8C, 1);
            end;
          end;
        end;
        if FC8 and not FA0.dep_0079AC88(I).F2D and not F10D then begin
          FB8.dep_00877478(P1);
          if FF4 or FF5 then begin
            P1.F64.dep_0088EF90(2);
            P1.F64.dep_0088FB78(6, 7);
            C4 := FB8.FA8.F18;
            if FF4 then C4.A := C4.A * FEC / FE4 else C4.A := C4.A * FF0 / FE8;
            dep_004AFCA4(@C4);
          end;
          dep_004AFC6C(3);
          V78 := dep_004A2504(FA0.dep_0079AC88(I).F14, V48);
          V78 := dep_004A2338(V78, dep_004A368C(V48, K * 2 / Cnt));
          if FA0.dep_0079AC88(I).F64 then V78.Y := FA0.dep_0079AC88(I).F68 else M(V78.X, V78.Y, -V78.Z);
          V84 := V78;
          for JJ := 0 to Cnt - 1 do begin
            dep_004AFE9C(@V84);
            V84 := dep_004A2504(V84, dep_004A368C(V48, 2 / Cnt));
            if FA0.dep_0079AC88(I).F64 then V84.Y := FA0.dep_0079AC88(I).F68 else M(V84.X, V84.Y, -V84.Z);
          end;
          for JJ := 0 to C - 1 do begin
            dep_004AFE9C(@V84);
            V84 := dep_004A2338(V84, dep_004A368C(V54, 1 / C));
            if FA0.dep_0079AC88(I).F64 then V84.Y := FA0.dep_0079AC88(I).F68 else M(V84.X, V84.Y, -V84.Z);
          end;
          for K := 0 to Cnt - 1 do begin
            dep_004AFE9C(@V84);
            V84 := dep_004A2338(V84, dep_004A368C(V48, 2 / Cnt));
            if FA0.dep_0079AC88(I).F64 then V84.Y := FA0.dep_0079AC88(I).F68 else M(V84.X, V84.Y, -V84.Z);
          end;
          for JJ := 0 to C - 1 do begin
            dep_004AFE9C(@V84);
            V84 := dep_004A2504(V84, dep_004A368C(V54, 1 / C));
            if FA0.dep_0079AC88(I).F64 then V84.Y := FA0.dep_0079AC88(I).F68 else M(V84.X, V84.Y, -V84.Z);
          end;
          dep_004AFE9C(@V78);
          dep_004AFCD4;
          FB8.dep_00877624(P1);
        end;
        if FCC.F64 and not FA0.dep_0079AC88(I).F2D then begin
          if FF4 then FCC.F110 := FEC / FE4
          else if FF5 then FCC.F110 := FF0 / FE8;
          FCC.F10C := FF4 or FF5;
          if (F104 <= 0) or (F100 <= 0) then FCC.dep_0059B504(FFC)
          else begin
            B := False;
            FA0.dep_0079AC88(I).F4.dep_007BDF6C(FA0.dep_0079AC88(I).F14.X, FA0.dep_0079AC88(I).F14.Z, F104, F100);
            for J := 0 to FA0.dep_0079AC88(I).F4.dep_007BDF54 - 1 do
              if (FA0.dep_0079AC88(I).F4.dep_007BDF28(J) is TC007C3160) and (FA0.dep_0079AC88(I).F4.dep_007BDF28(J).FAC <> nil) and FA0.dep_0079AC88(I).F4.dep_007B049C.dep_0078EBD8(FA0.dep_0079AC88(I).F4.dep_007BDF28(J).FA8) then begin
                B := True;
                Break;
              end;
            if B then FCC.dep_0059B504(FF8) else FCC.dep_0059B504(FFC);
          end;
          V6C := dep_004A368C(FA0.dep_0079AC88(I).F3C, -FD4);
          V60 := dep_004A368C(FA0.dep_0079AC88(I).F3C, -(FD0 + FD4));
          FCC.FB0.dep_00890D00(dep_004A2338(FA0.dep_0079AC88(I).F14, V6C));
          FCC.FB4.dep_00890D00(dep_004A2338(FA0.dep_0079AC88(I).F14, V60));
          FCC.FF0 := FA0.dep_0079AC88(I).F64;
          FCC.FF4 := FA0.dep_0079AC88(I).F68;
          FCC.V36(P1);
        end;
      end;
    end;
  end else begin
    FD8.FA8 := M;
    if FF4 then FD8.F110 := FEC / FE4
    else if FF5 then FD8.F110 := FF0 / FE8;
    FD8.F10C := FF4 or FF5;
    for I := 0 to FA0.FC - 1 do begin
      V60 := dep_00510528(FA0.dep_0079AC88(I).F48, FA0.dep_0079AC88(I).F14);
      B := True;
      if F108 > 0 then
        for J := 0 to I - 1 do
          if dep_004A6520(dep_004A67B8(dep_004A3528(V60, dep_00510528(FA0.dep_0079AC88(J).F48, FA0.dep_0079AC88(J).F14)))) < F108 then begin
            B := False;
            Break;
          end;
      if B then begin
        V6C := dep_004A368C(V60, -FE0);
        V60 := dep_004A368C(V60, -(FDC + FE0));
        FD8.FB0.dep_00890D00(dep_004A2338(FA0.dep_0079AC88(I).F14, V60));
        FD8.FB4.dep_00890D00(dep_004A2338(FA0.dep_0079AC88(I).F14, V6C));
        FD8.V36(P1);
      end;
    end;
  end;
end;

end.
