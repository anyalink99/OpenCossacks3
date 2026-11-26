unit GB007B7D4C;
interface
uses GC007B7D4C;
type
PVec3 = ^TVec3;
TVL = class;
PSingle = ^Single;
TSingleArr = array[0..100000] of Single;
PSingleArr = ^TSingleArr;
TIntArr = array[0..100000] of Integer;
PIntArr = ^TIntArr;
TIL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$17] of Byte;
  F24: PIntArr;
end;
TFL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$17] of Byte;
  F24: PSingleArr;
end;
TVecArr = array[0..100000] of TVec3;
PVecArr = ^TVecArr;
TPt = packed record X, Y: Integer; end;
TMap = class(TObject)
  Pad0: array[0..3] of Byte;
  F8, FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Byte;
end;
TMgr = class(TObject)
  function dep_0073FA38(A: Integer; const P, Q: TVec3; var O: TObject; var R: TVec3): Boolean;
end;
TPlace = class(TObject)
  function dep_007324DC(S: TObject; var V: TVec3): Boolean;
end;
TPF2 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TVL;
  function dep_007E580C(const A, B: TVec3; C, D, E: Integer): Boolean;
end;
TPF = class(TObject)
  function dep_007E5FA8: TPF2;
end;
TGame = class(TObject)
  Pad0: array[0..$57] of Byte;
  F5C: TMap;
  Pad1: array[0..7] of Byte;
  F68: TMgr;
  F6C: TPlace;
  procedure dep_007175F0(var H: Single; X, Z: Single);
end;
PGame = ^TGame;
TGrid = class(TObject)
  F4, F8: Integer;
  Pad0: array[0..$17] of Byte;
  F24, F28, F2C, F30, F34, F38, F3C, F40, F44: TVL;
  F48, F4C: TVL;
  Pad1: array[0..$B] of Byte;
  F5C: TPF;
  function dep_007D9374(const V: TVec3): TPt;
end;
TNP = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
end;
TNav = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TNP;
  Pad1: array[0..3] of Byte;
  F10, F18: TPt;
  function dep_0085DDF0: Boolean;
  procedure dep_0085F800(L: TVL);
  procedure dep_0085D154(X, Y, R: Integer; var OX, OY: Integer);
end;
TTerr = class(TObject)
  F4: TGrid;
  Pad0: array[0..3] of Byte;
  FC: TNav;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function dep_0084A7D8(X, Y: Integer): Boolean;
  function dep_0084B10C(const A, B: TVec3; R: Single; var O: TVec3): TVec3;
end;
TMember = class;
TBox = class(TObject)
  Pad0: array[0..$37] of Byte;
  F3C, F40, F44, F48: Integer;
  procedure dep_007C1EDC;
  procedure dep_007C1F90;
  function dep_007C126C(X, Y: Integer): TMember;
end;
TShape = class(TObject)
  function dep_00890D28: TVec3;
end;
TObj24 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TShape;
  Pad1: array[0..3] of Byte;
  F4C: TShape;
end;
TUnitX = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: Integer;
end;
TRnd = class(TObject)
  function dep_0078EE24: Single;
end;
TOwn = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TRnd;
end;
TObj160 = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: TVec3;
end;
TPtObj = class(TObject)
  F4: TVec3;
  F10: Integer;
end;
TUnit = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: Integer;
  Pad0b: array[0..$9F] of Byte;
  FE8: Integer;
  Pad1: array[0..$73] of Byte;
  F160: TObj160;
  function dep_007D1E20: Integer;
  function dep_007D5A2C(I: Integer): TPtObj;
  procedure dep_007D5AC0;
  procedure dep_007D1D34(I: Integer);
  procedure dep_007D5A8C(I: Integer);
  procedure dep_007D5A50(I: Integer; const V: TVec3);
  procedure dep_007D223C;
  procedure dep_007D5C00;
  procedure dep_007D23D8(const V: TVec3);
  procedure dep_007D23CC(B: Boolean);
  function dep_007D5A40(const V: TVec3): TUnitX;
end;
TMember = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TShape;
  Pad1: array[0..3] of Byte;
  F4C: TShape;
  Pad2: array[0..$7B] of Byte;
  FCC: TUnit;
  function dep_007C7E80: Integer;
  function dep_007CC1B8: TVec3;
  function dep_007CC45C: TVec3;
end;
TVL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$17] of Byte;
  F24: PVecArr;
  procedure dep_V0; virtual;
  procedure dep_V4; virtual;
  procedure dep_V8(P: Pointer); virtual;
  procedure dep_VC; virtual;
  procedure dep_V10; virtual;
  procedure dep_V14; virtual;
  procedure dep_V18; virtual;
  procedure dep_V1C; virtual;
  procedure dep_V20; virtual;
  procedure dep_V24; virtual;
  procedure dep_V28; virtual;
  procedure dep_V2C; virtual;
  procedure dep_V30; virtual;
  procedure dep_V34; virtual;
  procedure dep_V38; virtual;
  procedure dep_V3C; virtual;
  procedure dep_V40; virtual;
  procedure dep_V44; virtual;
  procedure dep_V48; virtual;
  procedure dep_V4C; virtual;
  procedure dep_V50; virtual;
  procedure dep_V54(const V: TVec3); virtual;
  procedure dep_00596FE0(const V: TVec3; L: TVL);
  procedure dep_00597658(L: TVL; A: Single);
  procedure dep_005974E8(L: TVL; M: TVL);
  function dep_00597308(L: TVL; var A: TVec3; T: Single; var B: TVec3): Single;
  procedure dep_004AA56C(I: Integer);
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004A96C4;
  procedure dep_004A9C10(const V: TVec3);
  procedure dep_004A96E8(I: Integer);
end;
TMembers = array[0..1000] of TMember;
PMembers = ^TMembers;
TArr = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PMembers;
end;
TSorted = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PMembers;
  FC: Integer;
  procedure dep_V0; virtual;
  procedure dep_V4; virtual;
  procedure dep_V8(P: Pointer); virtual;
  procedure dep_0089DEC0(I, J: Integer);
end;
TX = class(TObject)
  F4: TOwn;
  Pad00: array[0..7] of Byte;
  F10: TArr;
  F14: TBox;
  Pad0: array[0..$2F] of Byte;
  F48, F54: TVec3;
  F60: Boolean;
  F61: Boolean;
  Pad1: array[0..1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad2: array[0..$B] of Byte;
  F88, F8C, F90, F94: Single;
  F98: Boolean;
  Pad2b: array[0..2] of Byte;
  F9C: Single;
  FA0, FA1, FA2, FA3, FA4, FA5, FA6: Boolean;
  Pad3: array[0..0] of Byte;
  FA8, FAC: Integer;
  Pad4: array[0..3] of Byte;
  FB4: Integer;
  FB8, FB9, FBA, FBB, FBC, FBD: Boolean;
  Pad6b: array[0..1] of Byte;
  FC0: Single;
  Pad6c: array[0..3] of Byte;
  FC8: Boolean;
  Pad7: array[0..$42] of Byte;
  F10C: TTerr;
  Pad8: array[0..$33] of Byte;
  F144, F145: Boolean;
  Pad9: array[0..$25] of Byte;
  F16C: Boolean;
  Pad9c: array[0..2] of Byte;
  F170, F174, F178: Single;
  Pad9d: array[0..$13] of Byte;
  F190: TSorted;
  Pad9b: array[0..3] of Byte;
  F198: Pointer;
  F19C: Integer;
  F1A0: Boolean;
  Pad10: array[0..2] of Byte;
  function dep_007B55D0(const A, B: TVec3; S: Single): Boolean;
  function dep_007B5D74(const A, B: TVec3; var C: TVec3): Boolean;
  function dep_007B5434(const A, B: TVec3; D, R: Single): TVec3;
  procedure dep_007B65FC;
  procedure dep_007B3C28;
  procedure dep_007B7264;
  function dep_007B1F4C: Integer;
  procedure Run(V: TVec3);
end;
function dep_004A6A5C(X: Single): Integer;
function dep_004A6AA0(X: Single): Integer;
function dep_004A64B8(X: Extended): Extended;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single);
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A3A84(var V: TVec3; const A; S: Single);
procedure dep_004A359C(var V: TVec3);
function dep_004A27A4(const A: TVec3; const B; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A3950(const A, B: TVec3): Single;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_0050E24C(A1, A2, A3, A4, A5, A6, A7, A8: Single; var X, Y: Single): Boolean;
function dep_0050DFF8(A1, A2, A3, A4, A5, A6, A7, A8: Single; var X, Y: Single): Boolean;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A59E8(const A, B, C: TVec3): Single;
function dep_004A698C(X: Single): Integer;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
function dep_004A3528(const A: TVec3; const B): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A2A60(const A: TVec3; const B): TVec3;
function dep_004A3564(const V: TVec3): TVec3;
function dep_0043A23C(A, B: Single): Single;
function dep_004A3988(const A, B: TVec3): Single;
function dep_0050FD4C(const A: TVec3; const B): Boolean;
var dep_008FC414: PGame;
var dep_008FC6BC: PVec3;
var dep_008FC834: PVec3;
var dep_008FC308: PVec3;
var dep_008FC428: PSingle;
var dep_008FC358: PVec3;

implementation
function TMgr.dep_0073FA38(A: Integer; const P, Q: TVec3; var O: TObject; var R: TVec3): Boolean; begin end;
function TPlace.dep_007324DC(S: TObject; var V: TVec3): Boolean; begin end;
function TPF2.dep_007E580C(const A, B: TVec3; C, D, E: Integer): Boolean; begin end;
function TPF.dep_007E5FA8: TPF2; begin end;
procedure TGame.dep_007175F0(var H: Single; X, Z: Single); begin end;
function TGrid.dep_007D9374(const V: TVec3): TPt; begin end;
function TNav.dep_0085DDF0: Boolean; begin end;
procedure TNav.dep_0085F800(L: TVL); begin end;
procedure TNav.dep_0085D154(X, Y, R: Integer; var OX, OY: Integer); begin end;
function TTerr.dep_0084A7D8(X, Y: Integer): Boolean; begin end;
function TTerr.dep_0084B10C(const A, B: TVec3; R: Single; var O: TVec3): TVec3; begin end;
procedure TBox.dep_007C1EDC; begin end;
procedure TBox.dep_007C1F90; begin end;
function TBox.dep_007C126C(X, Y: Integer): TMember; begin end;
function TShape.dep_00890D28: TVec3; begin end;
function TRnd.dep_0078EE24: Single; begin end;
function TUnit.dep_007D1E20: Integer; begin end;
function TUnit.dep_007D5A2C(I: Integer): TPtObj; begin end;
procedure TUnit.dep_007D5AC0; begin end;
procedure TUnit.dep_007D1D34(I: Integer); begin end;
procedure TUnit.dep_007D5A8C(I: Integer); begin end;
procedure TUnit.dep_007D5A50(I: Integer; const V: TVec3); begin end;
procedure TUnit.dep_007D223C; begin end;
procedure TUnit.dep_007D5C00; begin end;
procedure TUnit.dep_007D23D8(const V: TVec3); begin end;
procedure TUnit.dep_007D23CC(B: Boolean); begin end;
function TUnit.dep_007D5A40(const V: TVec3): TUnitX; begin end;
function TMember.dep_007C7E80: Integer; begin end;
function TMember.dep_007CC1B8: TVec3; begin end;
function TMember.dep_007CC45C: TVec3; begin end;
procedure TVL.dep_V0; begin end;
procedure TVL.dep_V4; begin end;
procedure TVL.dep_V8(P: Pointer); begin end;
procedure TVL.dep_VC; begin end;
procedure TVL.dep_V10; begin end;
procedure TVL.dep_V14; begin end;
procedure TVL.dep_V18; begin end;
procedure TVL.dep_V1C; begin end;
procedure TVL.dep_V20; begin end;
procedure TVL.dep_V24; begin end;
procedure TVL.dep_V28; begin end;
procedure TVL.dep_V2C; begin end;
procedure TVL.dep_V30; begin end;
procedure TVL.dep_V34; begin end;
procedure TVL.dep_V38; begin end;
procedure TVL.dep_V3C; begin end;
procedure TVL.dep_V40; begin end;
procedure TVL.dep_V44; begin end;
procedure TVL.dep_V48; begin end;
procedure TVL.dep_V4C; begin end;
procedure TVL.dep_V50; begin end;
procedure TVL.dep_V54(const V: TVec3); begin end;
procedure TVL.dep_00596FE0(const V: TVec3; L: TVL); begin end;
procedure TVL.dep_00597658(L: TVL; A: Single); begin end;
procedure TVL.dep_005974E8(L: TVL; M: TVL); begin end;
function TVL.dep_00597308(L: TVL; var A: TVec3; T: Single; var B: TVec3): Single; begin end;
procedure TVL.dep_004AA56C(I: Integer); begin end;
function TVL.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TVL.dep_004A95B4(N: Integer); begin end;
procedure TVL.dep_004A96C4; begin end;
procedure TVL.dep_004A9C10(const V: TVec3); begin end;
procedure TVL.dep_004A96E8(I: Integer); begin end;
procedure TSorted.dep_V0; begin end;
procedure TSorted.dep_V4; begin end;
procedure TSorted.dep_V8(P: Pointer); begin end;
procedure TSorted.dep_0089DEC0(I, J: Integer); begin end;
function TX.dep_007B55D0(const A, B: TVec3; S: Single): Boolean; begin end;
function TX.dep_007B5D74(const A, B: TVec3; var C: TVec3): Boolean; begin end;
function TX.dep_007B5434(const A, B: TVec3; D, R: Single): TVec3; begin end;
procedure TX.dep_007B65FC; begin end;
procedure TX.dep_007B3C28; begin end;
procedure TX.dep_007B7264; begin end;
function TX.dep_007B1F4C: Integer; begin end;
function dep_004A6A5C(X: Single): Integer; begin end;
function dep_004A6AA0(X: Single): Integer; begin end;
function dep_004A64B8(X: Extended): Extended; begin end;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single); begin end;
function dep_004A31FC(const V: TVec3): Single; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A3A84(var V: TVec3; const A; S: Single); begin end;
procedure dep_004A359C(var V: TVec3); begin end;
function dep_004A27A4(const A: TVec3; const B; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin end;
function dep_004A3950(const A, B: TVec3): Single; begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_0050E24C(A1, A2, A3, A4, A5, A6, A7, A8: Single; var X, Y: Single): Boolean; begin end;
function dep_0050DFF8(A1, A2, A3, A4, A5, A6, A7, A8: Single; var X, Y: Single): Boolean; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin end;
function dep_004A59E8(const A, B, C: TVec3): Single; begin end;
function dep_004A698C(X: Single): Integer; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
function dep_004A3528(const A: TVec3; const B): Single; begin end;
function dep_004A67B8(X: Single): Single; begin end;
function dep_004A2A60(const A: TVec3; const B): TVec3; begin end;
function dep_004A3564(const V: TVec3): TVec3; begin end;
function dep_0043A23C(A, B: Single): Single; begin end;
function dep_004A3988(const A, B: TVec3): Single; begin end;
function dep_0050FD4C(const A: TVec3; const B): Boolean; begin end;
procedure TX.Run(V: TVec3);
var
  N, J, I2: Integer;
  U: TUnit;
  U2: TMember;
  P48, P4C: TVL;
  L0: TVL;
  L4: TVL;
  L8: TVL;
  LC: TVL;
  L10: TVL;
  L14: TVL;
  L18: TVL;
  L1C: TVL;
  L20: TVL;
  L24: TMember;
  L28: Integer;
  L2C: Integer;
  L30: Integer;
  L34: Integer;
  L38: Single;
  L3C: Single;
  L40: Single;
  L44: Single;
  L48: Single;
  L4C: Boolean;
  L4D: Boolean;
  L50: Single;
  L54: Integer;
  L58: Single;
  L5C: Single;
  L60: Integer;
  L64: Integer;
  L68: Integer;
  L6C: Integer;
  L70: Integer;
  L74: Integer;
  L78: Single;
  L7C: Single;
  L80: Single;
  L84: Single;
  L88: Integer;
  L8C: Boolean;
  L8D: TPt;
  L98: Single;
  L9C: Integer;
  LA0: Integer;
  LA4: Integer;
  LA8: Integer;
  LAC: Single;
  LB0: Single;
  LB4: Integer;
  LB8: Integer;
  LBC: Integer;
  LC0: Integer;
  K: Integer;
  LF0, LFC, L108, L114, L120, L12C, L138, L144, L150, L15C, L168, L174, L180, L18C, L198, L1A4, L1B0, L1BC, L1C8, L1D4, L1E0, L1EC, L1F8, L204, L210, L21C: TVec3;
begin
  if F198 = nil then begin FA0 := False; FA1 := False; end;
  FAC := 1;
  FB4 := FAC;
  LA4 := F10C.F4.F4;
  LA8 := F10C.F4.F8;
  K := dep_008FC414^.F5C.F14;
  K := dep_004A6A5C(Sqrt(K));
  L5C := dep_008FC414^.F5C.F8 div 2;
  if V.X > L5C then V.X := L5C else if -L5C > V.X then V.X := -L5C;
  L5C := dep_008FC414^.F5C.FC div 2;
  if V.Z > L5C then V.Z := L5C else if -L5C > V.Z then V.Z := -L5C;
  L9C := dep_004A6AA0(K * V.Z) + LA8 div 2;
  LA0 := dep_004A6AA0(K * V.X) + LA4 div 2;
  F10C.FC.dep_0085D154(L9C, LA0, 10, L68, L6C);
  if (L9C <> L68) or (LA0 <> L6C) then begin
    V.X := L6C / K - (LA4 div 2) / K + 1 / K / 2;
    V.Z := L68 / K - (LA8 div 2) / K + 1 / K / 2;
  end;
  if F61 then begin
    F64 := V;
    if FBD then dep_004A2188(F70, Cos(dep_004A64B8(F9C + 90)), 0, -Sin(dep_004A64B8(F9C + 90)));
    dep_004A328C(F70);
    dep_007B65FC;
    FA0 := True;
    FA1 := True;
    if FA2 then FBA := False;
    FA8 := 0;
    Exit;
  end;
  dep_007B3C28;
  L28 := F14.F3C;
  L2C := F14.F40;
  L30 := F14.F48;
  L34 := F14.F44;
  L38 := (L28 + L2C) / 2;
  L3C := (L30 + L34) / 2;
  if not F144 then begin
    if F145 then L21C := F54 else L21C := F70;
    L210 := V;
    L204 := F48;
    L9C := dep_004A6AA0(K * L204.Z) + LA8 div 2;
    LA0 := dep_004A6AA0(K * L204.X) + LA4 div 2;
    if not F10C.dep_0084A7D8(LA0, L9C) then begin
      with dep_008FC414^.F68 do
      if dep_0073FA38(0, dep_004A27A4(L204, dep_008FC6BC^, 50), dep_004A27A4(L204, dep_008FC6BC^, -10), TObject(L24), L114) then begin
        L204 := L24.F44.dep_00890D28;
        L9C := dep_004A6AA0(K * L204.Z) + LA8 div 2;
        LA0 := dep_004A6AA0(K * L204.X) + LA4 div 2;
        if not F10C.dep_0084A7D8(LA0, L9C) then begin
          LF0 := L24.F4C.dep_00890D28;
          dep_004A359C(LF0);
          L18C := F10C.dep_0084B10C(L204, LF0, 100, L180);
          L204 := L18C;
        end;
      end else begin
        F10C.FC.dep_0085D154(L9C, LA0, 10, L68, L6C);
        if (L9C <> L68) or (LA0 <> L6C) then begin
          L204.X := L6C / K - (LA4 div 2) / K + 1 / K / 2;
          L204.Z := L68 / K - (LA8 div 2) / K + 1 / K / 2;
        end;
      end;
    end;
  end else begin
    L21C := F70;
    L210 := V;
    L204 := F64;
  end;
  if dep_0050FD4C(L204, L210) then begin
    if not dep_008FC414^.F6C.dep_007324DC(Self, V) then Exit;
    F64 := V;
    if not F144 then
      for L68 := 0 to dep_007B1F4C - 1 do begin
        K := K; K := K; K := K; K := K; K := K; K := K; K := K; K := K;
        with F10.F8^[L68].FCC do begin
          dep_007D5AC0;
          dep_007D1D34(0);
          FE8 := 0;
          dep_007D23CC(False);
        end;
      end;
    dep_007B7264;
    if not F144 then
      for L68 := 0 to dep_007B1F4C - 1 do
        F10.F8^[L68].FCC.dep_007D1D34(0);
    FA8 := 0;
    FA0 := True;
    FA1 := True;
    if FA2 then FBA := False;
  end else begin
  L0 := F10C.F4.F24;
  L0.dep_004A95B4(0);
  if F198 <> nil then
    L0.dep_V8(F198)
  else if dep_007B55D0(L204, L210, 0.5) then begin
    L0.dep_004A96C4;
    L0.dep_004A9C10(L204);
    L0.dep_004A9C10(L210);
    FA1 := True;
    if FA2 then FBA := False;
  end else begin
    F10C.FC.F10 := F10C.F4.dep_007D9374(L204);
    F10C.FC.F18 := F10C.F4.dep_007D9374(L210);
    if not F10C.dep_0084A7D8(F10C.FC.F10.X, F10C.FC.F10.Y) then begin
      L114 := L204;
      L9C := dep_004A6AA0(K * L114.Z) + LA8 div 2;
      LA0 := dep_004A6AA0(K * L114.X) + LA4 div 2;
      F10C.FC.dep_0085D154(L9C, LA0, 10, L68, L6C);
      if (L9C <> L68) or (LA0 <> L6C) then begin
        L114.X := L6C / K - (LA4 div 2) / K + 1 / K / 2;
        L114.Z := L68 / K - (LA8 div 2) / K + 1 / K / 2;
      end;
      F10C.FC.F10 := F10C.F4.dep_007D9374(L114);
    end;
    L8D := F10C.F4.dep_007D9374(L210);
    LB8 := F10C.FC.F8.F14;
    F10C.FC.F8.F14 := F10C.F14;
    if F10C.dep_0084A7D8(L8D.X, L8D.Y) then
      if F10C.FC.dep_0085DDF0 then F10C.FC.dep_0085F800(L0);
    F10C.FC.F8.F14 := LB8;
  end;
  if L0.F8 > 1 then begin
    if not dep_008FC414^.F6C.dep_007324DC(Self, V) then Exit;
    FA8 := 0;
    if not F144 then
      for L68 := 0 to dep_007B1F4C - 1 do begin
        with F10.F8^[L68].FCC do begin
          dep_007D5AC0;
          dep_007D1D34(0);
          FE8 := 0;
          dep_007D23CC(False);
        end;
      end;
    FA0 := True;
    L4 := F10C.F4.F28;
    L8 := F10C.F4.F2C;
    LC := F10C.F4.F30;
    L10 := F10C.F4.F34;
    L14 := F10C.F4.F38;
    L18 := F10C.F4.F3C;
    L1C := F10C.F4.F40;
    P48 := F10C.F4.F48;
    P4C := F10C.F4.F4C;
    L20 := F10C.F4.F44;
    L4.dep_004A95B4(0);
    L8.dep_004A95B4(0);
    LC.dep_004A95B4(0);
    L10.dep_004A95B4(0);
    L14.dep_004A95B4(0);
    L18.dep_004A95B4(0);
    L1C.dep_004A95B4(0);
    P48.dep_004A95B4(0);
    P4C.dep_004A95B4(0);
    L20.dep_004A95B4(0);
    L98 := 0.5;
    if L38 * F88 < 0.5 then L98 := 0.1;
    if L38 = 0 then L40 := L98 * 2 else L40 := L38 * F88;
    if F198 = nil then begin
      L68 := 0;
      while L0.F8 - 1 > L68 do begin
        L6C := L68 + 2;
        while L0.F8 > L6C do begin
          LF0 := dep_004A2504(L0.F24^[L6C], L0.F24^[L68]);
          L174 := dep_007B5434(L0.F24^[L68], LF0, dep_004A3910(L0.F24^[L68], L0.F24^[L6C]), L98);
          if dep_004A3950(L174, L0.F24^[L6C]) >= L98 then Break;
          L0.dep_004A96E8(L6C - 1);
        end;
        Inc(L68);
      end;
    end;
    for L68 := 0 to L0.F8 - 2 do begin
      LF0 := dep_004A2504(L0.F24^[L68 + 1], L0.F24^[L68]);
      LF0.Y := 0;
      dep_004A328C(LF0);
      LFC := dep_004A3308(dep_004A3C30(LF0, 1.5707964));
      L108 := dep_004A3308(dep_004A3C30(LF0, -1.5707964));
      L4.dep_004A9C10(dep_004A2338(L0.F24^[L68], dep_004A368C(LFC, L40)));
      L8.dep_004A9C10(dep_004A2338(L0.F24^[L68], dep_004A368C(L108, L40)));
    end;
    if L0.F8 > 1 then begin
      LF0 := dep_004A2504(L0.F24^[L0.F8 - 1], L0.F24^[L0.F8 - 2]);
      LF0.Y := 0;
      dep_004A328C(LF0);
      LFC := dep_004A3308(dep_004A3C30(LF0, 1.5707964));
      L108 := dep_004A3308(dep_004A3C30(LF0, -1.5707964));
      L4.dep_004A9C10(dep_004A2338(L0.F24^[L0.F8 - 1], dep_004A368C(LFC, L40)));
      L8.dep_004A9C10(dep_004A2338(L0.F24^[L0.F8 - 1], dep_004A368C(L108, L40)));
    end;
    for L68 := 0 to L0.F8 - 2 do begin
      if dep_0050DFF8(L4.F24^[L68].X, L4.F24^[L68].Z, L0.F24^[L68].X, L0.F24^[L68].Z, L4.F24^[L68 + 1].X, L4.F24^[L68 + 1].Z, L0.F24^[L68 + 1].X, L0.F24^[L68 + 1].Z, L78, L7C) then begin
        dep_004A2188(L174, L78, 0, L7C);
        L4.F24^[L68] := L174;
        L4.F24^[L68 + 1] := L174;
      end;
      if dep_0050DFF8(L8.F24^[L68].X, L8.F24^[L68].Z, L0.F24^[L68].X, L0.F24^[L68].Z, L8.F24^[L68 + 1].X, L8.F24^[L68 + 1].Z, L0.F24^[L68 + 1].X, L0.F24^[L68 + 1].Z, L78, L7C) then begin
        dep_004A2188(L174, L78, 0, L7C);
        L8.F24^[L68] := L174;
        L8.F24^[L68 + 1] := L174;
      end;
    end;
    for L68 := 0 to L0.F8 - 2 do begin
      L50 := dep_005103E0(L0.F24^[L68 + 1], L0.F24^[L68]);
      LF0 := dep_004A2504(L0.F24^[L68 + 1], L0.F24^[L68]);
      dep_004A328C(LF0);
      LFC := dep_004A3308(dep_004A3C30(LF0, 1.5707964));
      L108 := dep_004A3308(dep_004A3C30(LF0, -1.5707964));
      L14.dep_004A96C4;
      L18.dep_004A96C4;
      L5C := dep_004A59E8(L4.F24^[L68 + 1], L0.F24^[L68], LFC);
      L1B0 := L0.F24^[L68];
      if L5C > L50 then L1BC := L0.F24^[L68 + 1] else L1BC := dep_004A2338(L0.F24^[L68], dep_004A368C(LF0, L5C));
      L44 := dep_005103E0(L0.F24^[L68], L4.F24^[L68]);
      if dep_0050FD4C(L4.F24^[L68 + 1], L4.F24^[L68]) then L48 := L44 else L48 := dep_004A59E8(L1BC, L4.F24^[L68], dep_004A3308(dep_004A2504(L4.F24^[L68 + 1], L4.F24^[L68])));
      N := dep_004A698C(dep_005103E0(L1B0, L1BC) / L98);
      if N > 0 then
        for L60 := 0 to N do
          L14.dep_004A9C10(dep_007B5434(dep_004A2C00(L1B0, L1BC, L60 / N), LFC, dep_004A2B6C(L44, L48, L60 / N), L98))
      else
        L14.dep_004A9C10(dep_007B5434(L1B0, LFC, L44, L98));
      L5C := dep_004A59E8(L8.F24^[L68 + 1], L0.F24^[L68], L108);
      L1B0 := L0.F24^[L68];
      if L5C > L50 then L1BC := L0.F24^[L68 + 1] else L1BC := dep_004A2338(L0.F24^[L68], dep_004A368C(LF0, L5C));
      L44 := dep_005103E0(L0.F24^[L68], L8.F24^[L68]);
      if dep_0050FD4C(L8.F24^[L68 + 1], L8.F24^[L68]) then L48 := L44 else L48 := dep_004A59E8(L1BC, L8.F24^[L68], dep_004A3308(dep_004A2504(L8.F24^[L68 + 1], L8.F24^[L68])));
      N := dep_004A698C(dep_005103E0(L1B0, L1BC) / L98);
      if N > 0 then
        for L60 := 0 to N do
          L18.dep_004A9C10(dep_007B5434(dep_004A2C00(L1B0, L1BC, L60 / N), L108, dep_004A2B6C(L44, L48, L60 / N), L98))
      else
        L18.dep_004A9C10(dep_007B5434(L1B0, L108, L44, L98));
      LC.dep_004A96C4;
      L10.dep_004A96C4;
      L14.dep_00596FE0(L108, LC);
      L18.dep_00596FE0(LFC, L10);
      L80 := dep_004A67B8(dep_004A3528(LF0, dep_008FC834^));
      if dep_004A2A60(LF0, dep_008FC834^).Y < 0 then L80 := -L80;
      L5C := dep_004A3910(L14.F24^[0], L18.F24^[0]);
      L198 := LC.F24^[0];
      LC.dep_V54(dep_004A3564(LC.F24^[0]));
      LC.dep_00597658(L14, L80);
      L1A4 := L10.F24^[0];
      L10.dep_V54(dep_004A3564(L10.F24^[0]));
      L10.dep_00597658(L18, L80);
      L18.dep_V54(dep_004A368C(dep_008FC358^, L5C));
      L14.dep_005974E8(L18, L1C);
      for L60 := 0 to L1C.F8 - 1 do begin
        L14.dep_00597308(L18, L180, TFL(L1C).F24^[L60], L18C);
        L180 := dep_004A3C30(L180, -L80);
        L180 := dep_004A2338(L180, L198);
        L180.Y := 0;
        L18C := dep_004A2338(L18C, dep_004A368C(dep_004A3564(dep_008FC358^), L5C));
        L18C := dep_004A3C30(L18C, -L80);
        L18C := dep_004A2338(L18C, L1A4);
        L18C.Y := 0;
        P48.dep_004A9C10(L180);
        P4C.dep_004A9C10(L18C);
        L20.dep_004AA56C(L68);
      end;
      L150 := LF0;
    end;
    for L68 := 0 to P48.F8 - 2 do begin
      if dep_005103E0(P48.F24^[L68], P4C.F24^[L68]) > dep_008FC428^ then begin
        LFC := dep_004A3308(dep_004A2504(P48.F24^[L68], P4C.F24^[L68]));
        L108 := dep_004A3308(dep_004A2504(P4C.F24^[L68], P48.F24^[L68]));
      end else begin
        LFC := dep_008FC834^;
        L108 := dep_004A3564(LFC);
      end;
      L12C := P4C.F24^[L68];
      L120 := P48.F24^[L68];
      dep_0050E24C(L0.F24^[TIL(L20).F24^[L68 + 1] + 1].X, L0.F24^[TIL(L20).F24^[L68 + 1] + 1].Z, L0.F24^[TIL(L20).F24^[L68 + 1]].X, L0.F24^[TIL(L20).F24^[L68 + 1]].Z, P48.F24^[L68 + 1].X, P48.F24^[L68 + 1].Z, P4C.F24^[L68 + 1].X, P4C.F24^[L68 + 1].Z, L174.X, L174.Z);
      dep_0050E24C(L0.F24^[TIL(L20).F24^[L68] + 1].X, L0.F24^[TIL(L20).F24^[L68] + 1].Z, L0.F24^[TIL(L20).F24^[L68]].X, L0.F24^[TIL(L20).F24^[L68]].Z, P48.F24^[L68].X, P48.F24^[L68].Z, P4C.F24^[L68].X, P4C.F24^[L68].Z, L120.X, L120.Z);
      L174.Y := 0;
      L120.Y := 0;
      L12C := L120;
      L8C := False;
      L6C := L68 + 1;
      while (P48.F8 - 1 > L6C) and not L8C do begin
        L8C := dep_0050E24C(P48.F24^[L68].X, P48.F24^[L68].Z, P4C.F24^[L68].X, P4C.F24^[L68].Z, P48.F24^[L6C].X, P48.F24^[L6C].Z, P4C.F24^[L6C].X, P4C.F24^[L6C].Z, L1C8.X, L1C8.Z);
        L1C8.Y := 0;
        if dep_005103E0(L1C8, P4C.F24^[L68]) > L40 * 4 then L8C := False;
        Inc(L6C);
      end;
      L4D := True;
      L4C := True;
      if dep_0050FD4C(LFC, dep_008FC308^) or dep_0050FD4C(L108, dep_008FC308^) then begin
        L4D := False;
        L4C := False;
      end;
      while (dep_005103E0(L120, L12C) <= L40 * 2) and (L4D or L4C) do begin
        if L4D then begin
          if L8C then
            if GC007B7D4C.dep_004A3528((dep_004A2504(P48.F24^[L68], L1C8)), (dep_004A2504(L120, L1C8))) < 0 then L4D := False;
          if L4D then P48.F24^[L68] := L120 else P48.F24^[L68] := L1C8;
          L120 := dep_004A2338(L120, dep_004A368C(LFC, L98));
          if L4D then
            if ((P48.F8 - 1 > L68) and not dep_007B55D0(L120, P48.F24^[L68 + 1], L98)) or ((L68 > 0) and not dep_007B55D0(L120, P48.F24^[L68 - 1], L98)) then L4D := False;
        end;
        if L4C then begin
          if L8C then
            if GC007B7D4C.dep_004A3528((dep_004A2504(P4C.F24^[L68], L1C8)), (dep_004A2504(L12C, L1C8))) < 0 then L4C := False;
          if L4C then P4C.F24^[L68] := L12C else P4C.F24^[L68] := L1C8;
          L12C := dep_004A2338(L12C, dep_004A368C(L108, L98));
          if L4C then
            if ((P48.F8 - 1 > L68) and not dep_007B55D0(L12C, P4C.F24^[L68 + 1], L98)) or ((L68 > 0) and not dep_007B55D0(L12C, P4C.F24^[L68 - 1], L98)) then L4C := False;
        end;
      end;
    end;
    if F198 = nil then begin
      L68 := 0;
      while P48.F8 - 1 > L68 do begin
        L6C := L68 + 2;
        while L6C < P48.F8 do begin
          L8C := True;
          for J := L28 to L2C do begin
            if L2C - L28 <> 0 then L180 := dep_004A2C00(P48.F24^[L68], P4C.F24^[L68], (J - L28) / (L2C - L28)) else L180 := dep_004A2C00(P48.F24^[L68], P4C.F24^[L68], 0.5);
            if L2C - L28 <> 0 then L18C := dep_004A2C00(P48.F24^[L6C], P4C.F24^[L6C], (J - L28) / (L2C - L28)) else L18C := dep_004A2C00(P48.F24^[L6C], P4C.F24^[L6C], 0.5);
            if not dep_007B55D0(L180, L18C, L98) then begin
              L8C := False;
              Break;
            end;
          end;
          if not L8C then Break;
          P48.dep_004A96E8(L6C - 1);
          P4C.dep_004A96E8(L6C - 1);
          L20.dep_004A96E8(L6C - 1);
        end;
        Inc(L68);
      end;
    end;
    for L68 := 0 to P48.F8 - 2 do begin
      if dep_005103E0(P48.F24^[L68], P4C.F24^[L68]) > dep_008FC428^ then begin
        LFC := dep_004A3308(dep_004A2504(P48.F24^[L68], P4C.F24^[L68]));
        L108 := dep_004A3308(dep_004A2504(P4C.F24^[L68], P48.F24^[L68]));
      end else begin
        LFC := dep_008FC834^;
        L108 := dep_004A3564(LFC);
      end;
      L12C := P4C.F24^[L68];
      L120 := P48.F24^[L68];
      L8C := False;
      L6C := L68 + 1;
      while (P48.F8 - 1 > L6C) and not L8C do begin
        L8C := dep_0050E24C(P48.F24^[L68].X, P48.F24^[L68].Z, P4C.F24^[L68].X, P4C.F24^[L68].Z, P48.F24^[L6C].X, P48.F24^[L6C].Z, P4C.F24^[L6C].X, P4C.F24^[L6C].Z, L1C8.X, L1C8.Z);
        L1C8.Y := 0;
        if dep_005103E0(L1C8, P4C.F24^[L68]) > L40 * 4 then L8C := False;
        Inc(L6C);
      end;
      L4D := True;
      L4C := True;
      if dep_0050FD4C(LFC, dep_008FC308^) or dep_0050FD4C(L108, dep_008FC308^) then begin
        L4D := False;
        L4C := False;
      end;
      L12C := dep_004A2338(L12C, dep_004A368C(dep_004A3308(L108), L98 / 10));
      L120 := dep_004A2338(L120, dep_004A368C(dep_004A3308(LFC), L98 / 10));
      while (dep_005103E0(L120, L12C) <= L40 * 2) and (L4D or L4C) do begin
        if L4D then begin
          if L8C then
            if GC007B7D4C.dep_004A3528((dep_004A2504(P48.F24^[L68], L1C8)), (dep_004A2504(L120, L1C8))) < 0 then L4D := False;
          if L4D then P48.F24^[L68] := L120 else P48.F24^[L68] := L1C8;
          L120 := dep_004A2338(L120, dep_004A368C(LFC, L98));
          if L4D then
            if ((P48.F8 - 1 > L68) and not dep_007B55D0(L120, P48.F24^[L68 + 1], L98)) or ((L68 > 0) and not dep_007B55D0(L120, P48.F24^[L68 - 1], L98)) then L4D := False;
        end;
        if L4C then begin
          if L8C then
            if GC007B7D4C.dep_004A3528((dep_004A2504(P4C.F24^[L68], L1C8)), (dep_004A2504(L12C, L1C8))) < 0 then L4C := False;
          if L4C then P4C.F24^[L68] := L12C else P4C.F24^[L68] := L1C8;
          L12C := dep_004A2338(L12C, dep_004A368C(L108, L98));
          if L4C then
            if ((P48.F8 - 1 > L68) and not dep_007B55D0(L12C, P4C.F24^[L68 + 1], L98)) or ((L68 > 0) and not dep_007B55D0(L12C, P4C.F24^[L68 - 1], L98)) then L4C := False;
        end;
      end;
    end;
    FA5 := False;
    FA6 := False;
    if (L0.F8 > 1) and (GC007B7D4C.dep_004A3528((F70), (dep_004A2504(L0.F24^[1], L204))) < 0) then FA5 := True;
    if P48.F8 > 0 then F64 := dep_004A2C00(P48.F24^[P48.F8 - 1], P4C.F24^[P4C.F8 - 1], 0.5) else F64 := L210;
    LF0 := F70;
    F70 := L150;
    if FBD then dep_004A2188(F70, Cos(dep_004A64B8(F9C + 90)), 0, -Sin(dep_004A64B8(F9C + 90)));
    dep_004A328C(F70);
    if L0.F8 > 1 then begin
      L174 := dep_004A2504(L0.F24^[L0.F8 - 1], L0.F24^[L0.F8 - 2]);
      if (dep_004A31FC(L174) > 0) and (dep_004A3528(F70, L174) < 0) then FA6 := True;
    end;
    if FA5 and FB8 then F14.dep_007C1EDC;
    if FA5 and FB9 then F14.dep_007C1F90;
    L74 := 0;
    for L60 := 0 to P48.F8 - 1 do begin
      L180 := P48.F24^[L60];
      L18C := P4C.F24^[L60];
      if dep_005103E0(L180, L18C) > L40 * 2 then begin
        L50 := (dep_005103E0(L180, L18C) - L40 * 2) / 2 * 0.95;
        L180 := dep_004A2338(L180, dep_004A368C(dep_004A3308(dep_004A2504(L18C, L180)), L50));
        L18C := dep_004A2338(L18C, dep_004A368C(dep_004A3308(dep_004A2504(L180, L18C)), L50));
      end;
      for L70 := L34 downto L30 do
        for J := L28 to L2C do
          if F14.dep_007C126C(L70, J) <> nil then begin
            if L2C - L28 <> 0 then L174 := dep_004A2C00(L180, L18C, (J - L28) / (L2C - L28)) else L174 := dep_004A2C00(L18C, L18C, 0.5);
            L174.Y := 0;
            F14.dep_007C126C(L70, J).FCC.dep_007D5A40(L174);
          end;
      if FBA then begin
        L5C := dep_005103E0(P48.F24^[L60], P4C.F24^[L60]);
        if P48.F8 - 1 > L60 then L58 := dep_005103E0(P48.F24^[L60 + 1], P4C.F24^[L60 + 1]);
      end;
      if FBA and (P48.F8 - 1 > L60) and (FC0 * L40 * 2 < L5C) and (FC0 * L40 * 2 < L58) then begin
        L180 := dep_004A2C00(P48.F24^[L60], P4C.F24^[L60], 0.5);
        L18C := dep_004A2C00(P48.F24^[L60 + 1], P4C.F24^[L60 + 1], 0.5);
        if not dep_0050FD4C(L180, L18C) then LF0 := dep_004A3308(dep_004A2504(L18C, L180))
        else if not dep_0050FD4C(P48.F24^[L60 + 1], P48.F24^[L60]) then LF0 := dep_004A3308(dep_004A2504(P48.F24^[L60 + 1], P48.F24^[L60]))
        else begin
          LF0 := dep_004A3308(dep_004A2504(P4C.F24^[L60], P48.F24^[L60]));
          dep_004A3A84(LF0, dep_008FC6BC^, 1.5707964);
        end;
        LFC := dep_004A3C30(LF0, 1.5707964);
        L108 := dep_004A3C30(LF0, -1.5707964);
        L120 := P48.F24^[L60];
        L12C := dep_004A2338(L120, L108);
        dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
        dep_004A2188(L198, L78, 0, L7C);
        if GC007B7D4C.dep_004A3528((dep_004A2504(L18C, L180)), (dep_004A2504(L198, L180))) < 0 then begin
          L12C := P4C.F24^[L60];
          L120 := dep_004A2338(L12C, LFC);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L198, L78, 0, L7C);
          if GC007B7D4C.dep_004A3528((dep_004A2504(L18C, L180)), (dep_004A2504(L198, L180))) < 0 then L198 := L180;
        end;
        L120 := P48.F24^[L60 + 1];
        L12C := dep_004A2338(L120, L108);
        dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
        dep_004A2188(L1A4, L78, 0, L7C);
        if GC007B7D4C.dep_004A3528((dep_004A2504(L18C, L180)), (dep_004A2504(L18C, L1A4))) < 0 then begin
          L12C := P4C.F24^[L60 + 1];
          L120 := dep_004A2338(L12C, LFC);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L1A4, L78, 0, L7C);
          if GC007B7D4C.dep_004A3528((dep_004A2504(L18C, L180)), (dep_004A2504(L18C, L1A4))) < 0 then L1A4 := L18C;
        end;
        if L60 = 0 then begin
          L1D4 := dep_004A2338(dep_004A2338(L204, dep_004A368C(LF0, (L3C + 1.1) * F8C)), dep_004A368C(LFC, L38 * F88));
          L1E0 := dep_004A2338(dep_004A2338(L204, dep_004A368C(LF0, (L3C + 1.1) * F8C)), dep_004A368C(L108, L38 * F88));
          L1EC := dep_004A2338(dep_004A2504(L204, dep_004A368C(LF0, (L3C + 1) * F8C)), dep_004A368C(L108, L38 * F88));
          L1F8 := dep_004A2338(dep_004A2504(L204, dep_004A368C(LF0, (L3C + 1) * F8C)), dep_004A368C(LFC, L38 * F88));
          L120 := dep_004A2338(L1D4, LFC);
          L12C := dep_004A2338(L1D4, L108);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L174, L78, 0, L7C);
          L198 := L174;
          L120 := dep_004A2338(L1E0, LFC);
          L12C := dep_004A2338(L1E0, L108);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L174, L78, 0, L7C);
          if dep_005103E0(L18C, L174) < dep_005103E0(L18C, L198) then L198 := L174;
          L120 := dep_004A2338(L1EC, LFC);
          L12C := dep_004A2338(L1EC, L108);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L174, L78, 0, L7C);
          if dep_005103E0(L18C, L174) < dep_005103E0(L18C, L198) then L198 := L174;
          L120 := dep_004A2338(L1F8, LFC);
          L12C := dep_004A2338(L1F8, L108);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L174, L78, 0, L7C);
          if dep_005103E0(L18C, L174) < dep_005103E0(L18C, L198) then L198 := L174;
          L120 := dep_004A2338(L198, LFC);
          L12C := dep_004A2338(L198, L108);
          dep_0050E24C(L180.X, L180.Z, L18C.X, L18C.Z, L120.X, L120.Z, L12C.X, L12C.Z, L78, L7C);
          dep_004A2188(L198, L78, 0, L7C);
        end;
        if (GC007B7D4C.dep_004A3528((LF0), (dep_004A2504(L1A4, L198))) > 0) and (dep_005103E0(L198, L1A4) > (L34 - L30 + 1) * F8C) then begin
          Inc(L74);
          for L70 := L34 downto L30 do begin
            L120 := dep_004A2338(dep_004A2338(L198, dep_004A368C(LF0, (L34 - L70) * F8C)), LFC);
            L12C := dep_004A2338(dep_004A2338(L198, dep_004A368C(LF0, (L34 - L70) * F8C)), L108);
            dep_0050E24C(P48.F24^[L60].X, P48.F24^[L60].Z, P48.F24^[L60 + 1].X, P48.F24^[L60 + 1].Z, L120.X, L120.Z, L12C.X, L12C.Z, L180.X, L180.Z);
            dep_0050E24C(P4C.F24^[L60].X, P4C.F24^[L60].Z, P4C.F24^[L60 + 1].X, P4C.F24^[L60 + 1].Z, L120.X, L120.Z, L12C.X, L12C.Z, L18C.X, L18C.Z);
            L180.Y := 0;
            L18C.Y := 0;
            if dep_005103E0(L180, L18C) > L40 * 2 then begin
              L50 := (dep_005103E0(L180, L18C) - L40 * 2) / 2 * 0.95;
              L180 := dep_004A2338(L180, dep_004A368C(dep_004A3308(dep_004A2504(L18C, L180)), L50));
              L18C := dep_004A2338(L18C, dep_004A368C(dep_004A3308(dep_004A2504(L180, L18C)), L50));
            end;
            for J := L28 to L2C do
              if F14.dep_007C126C(L70, J) <> nil then begin
                if L2C - L28 <> 0 then L174 := dep_004A2C00(L180, L18C, (J - L28) / (L2C - L28)) else L174 := dep_004A2C00(L180, L18C, 0.5);
                L174.Y := 0;
                if F98 then
                  if L70 = L34 then dep_004A2188(L174, F4.F18.dep_0078EE24 * LF0.X / 2 * F90 + L174.X, L174.Y, F4.F18.dep_0078EE24 * LF0.Z / 2 * F94 + L174.Z)
                  else dep_004A2188(L174, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + L174.X, L174.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + L174.Z);
                with F14.dep_007C126C(L70, J).FCC.dep_007D5A40(L174) do F10 := L74;
              end;
          end;
        end;
      end;

    end;
    if FA6 and FB8 then F14.dep_007C1EDC;
    if FA6 and FB9 then F14.dep_007C1F90;
    FA4 := FA3 and (dep_007B1F4C > 2);
    FC8 := False;
    if F1A0 then begin
      for L60 := 0 to dep_007B1F4C - 1 do begin
        L24 := F10.F8^[L60];
        L174 := L24.FCC.F160.F10;
        L24.FCC.dep_007D5A2C(L24.FCC.dep_007D1E20 - 1).F4 := L174;
      end;
    end else if not FA4 then begin
      FC8 := False;
      LFC := dep_004A3C30(F70, 1.5707964);
      L108 := dep_004A3C30(F70, -1.5707964);
      L144 := F64;
      L138 := dep_007B5434(F64, dep_004A3564(F70), (L34 - L30 + 1) * F8C, L98);
      if (L34 - L30) * F8C > dep_005103E0(L138, F64) then begin
        L144 := dep_007B5434(F64, F70, (L34 - L30 + 1) * F8C - dep_005103E0(L138, F64), L98);
        FC8 := True;
      end;
      for L70 := L30 to L34 do begin
        L114 := dep_004A2338(L144, dep_004A368C(dep_004A3564(F70), (L70 - L30) * F8C));
        L120 := L114;
        L12C := L120;
        L4D := True;
        L4C := True;
        if dep_0050FD4C(LFC, dep_008FC308^) or dep_0050FD4C(L108, dep_008FC308^) then begin
          L4D := False;
          L4C := False;
        end;
        while (dep_005103E0(L120, L12C) < L40 * 2) and (L4D or L4C) do begin
          if L4D then begin
            L120 := dep_004A2338(L120, dep_004A368C(LFC, L98));
            if not dep_007B55D0(L120, P48.F24^[P48.F8 - 1], L98) then L4D := False;
          end;
          if L4D and (dep_005103E0(L120, L12C) <= L40 * 2) then L180 := L120;
          if L4C then begin
            L12C := dep_004A2338(L12C, dep_004A368C(L108, L98));
            if not dep_007B55D0(L12C, P4C.F24^[P4C.F8 - 1], L98) then L4C := False;
          end;
          if L4C and (dep_005103E0(L120, L12C) <= L40 * 2) then L18C := L12C;
        end;
        if (dep_0043A23C(F88, F8C) * 2 < Abs(L40 * 2 - dep_005103E0(L180, L18C))) or (dep_005103E0(dep_004A2C00(L180, L18C, 0.5), L114) > dep_0043A23C(F88, F8C) * 2) then FC8 := True;
        for J := L28 to L2C do
          if F14.dep_007C126C(L70, J) <> nil then begin
            if L2C - L28 <> 0 then L174 := dep_004A2C00(L180, L18C, (J - L28) / (L2C - L28)) else L174 := dep_004A2C00(L180, L18C, 0.5);
            L174.Y := 0;
            if F98 then dep_004A2188(L174, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + L174.X, L174.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + L174.Z);
            F14.dep_007C126C(L70, J).FCC.dep_007D5A40(L174);
          end;
      end;
    end else begin
      F190.dep_V8(F10);
      for L68 := 0 to F190.FC - 2 do
        for L6C := L68 + 1 to F190.FC - 1 do
          if F190.F8^[L68].dep_007C7E80 >= 500 then begin
            if F190.F8^[L6C].dep_007C7E80 < F190.F8^[L68].dep_007C7E80 then F190.dep_0089DEC0(L68, L6C);
          end else if F190.F8^[L6C].dep_007C7E80 < 500 then
            if F190.F8^[L6C].dep_007C7E80 > F190.F8^[L68].dep_007C7E80 then F190.dep_0089DEC0(L68, L6C);
      L64 := dep_007B1F4C - 1;
      if (L64 >= 1) and (F190.F8^[L64].dep_007C7E80 >= 500) then Dec(L64);
      I2 := 1;
      L60 := 0;
      while L60 < L64 do begin
        Inc(I2);
        Inc(L60, dep_004A698C(2 * Pi * F8C * I2 / F88));
      end;
      L68 := L64 - 1;
      for L70 := 1 to I2 do begin
        L84 := L70 * F8C;
        L60 := dep_004A698C(2 * Pi * L84 / F88);
        for J := 0 to L60 - 1 do begin
          L174 := dep_004A2338(dep_004A368C(dep_004A3C30(F70, J * (2 * Pi) / L60), L84), F64);
          L174.Y := 0;
          if F98 then dep_004A2188(L174, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + L174.X, L174.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + L174.Z);
          F190.F8^[L68].FCC.dep_007D5A40(L174);
          Dec(L68);
          if L68 < 1 then Break;
        end;
        if L68 < 1 then Break;
      end;
      if F190.F8^[dep_007B1F4C - 1].dep_007C7E80 >= 500 then begin
        L174 := F64;
        L174.Y := 0;
        if F98 then dep_004A2188(L174, (F4.F18.dep_0078EE24 - 0.5) * 2 * F90 + L174.X, L174.Y, (F4.F18.dep_0078EE24 - 0.5) * 2 * F94 + L174.Z);
        F190.F8^[dep_007B1F4C - 1].FCC.dep_007D5A40(L174);
      end;
    end;
    if FBC then
      for L60 := 0 to dep_007B1F4C - 1 do begin
        U := F10.F8^[L60].FCC;
        L8C := True;
        while (U.dep_007D1E20 > 2) and L8C do begin
          L180 := U.dep_007D5A2C(U.dep_007D1E20 - 1).F4;
          L18C := U.dep_007D5A2C(U.dep_007D1E20 - 3).F4;
          L180.Y := 0;
          L18C.Y := 0;
          if dep_007B55D0(L180, L18C, L98) then begin
            if U.dep_007D5A2C(U.dep_007D1E20 - 2).F10 > 0 then L8C := False
            else U.dep_007D5A8C(U.dep_007D1E20 - 2);
          end else L8C := False;
        end;
      end;
    if FBB then
      for L68 := 0 to dep_007B1F4C - 1 do begin
        with F10.F8^[L68].FCC do begin
        if dep_007D1E20 > 1 then begin
          L70 := 0;
          L1BC := dep_007D5A2C(L70 + 1).F4;
          L1B0 := F10.F8^[L68].F44.dep_00890D28;
          while (dep_007D1E20 - 1 > L70) and (dep_007D5A2C(L70).F10 = 0) and dep_007B55D0(L1B0, L1BC, L98) do begin
            Inc(L70);
            if dep_007D1E20 - 1 > L70 then L1BC := dep_007D5A2C(L70 + 1).F4;
          end;
          dep_007D1D34(L70);
          FE8 := L70;
        end else if dep_007D1E20 - 1 = 0 then begin
          dep_007D1D34(0);
          FE8 := 0;
        end;
        dep_007D223C;
        end;
      end;
    if F60 then
      for L68 := L30 to L34 do
        for L6C := L28 to L2C do
          if F14.dep_007C126C(L68, L6C) <> nil then begin
            U2 := F14.dep_007C126C(L68, L6C);
            for I2 := U2.FCC.F44 + 1 to U2.FCC.dep_007D1E20 - 1 do
              if dep_004A3988(U2.F44.dep_00890D28, U2.FCC.dep_007D5A2C(I2).F4) < dep_004A3988(U2.F44.dep_00890D28, U2.FCC.dep_007D5A2C(U2.FCC.F44).F4) then begin
                U2.FCC.dep_007D1D34(I2);
                U2.FCC.FE8 := I2;
              end;
            if not F16C then U2.FCC.dep_007D5C00;
          end;
    if F16C then begin
      LAC := (L34 - L30 + 1) * F170;
      if FA6 then
      for L68 := L30 to L34 do begin
        for L6C := L28 to L2C do begin
          U2 := F14.dep_007C126C(L68, L6C);
          if U2 <> nil then begin
            L180 := U2.dep_007CC1B8;
            L180.Y := 0;
            L18C := U2.dep_007CC45C;
            if dep_004A67B8(dep_004A3528(L180, L18C)) > F178 then begin
              LB0 := F4.F18.dep_0078EE24 * F174 - F174 / 2 + LAC;
              if F170 * 0.5 <= LB0 then begin
                U2.FCC.dep_007D23CC(True);
                U2.FCC.dep_007D23D8(dep_004A2338(U2.F44.dep_00890D28, dep_004A368C(U2.dep_007CC45C, LB0)));
              end;
            end;
            U2.FCC.dep_007D5C00;
          end;
        end;
        LAC := LAC - F170;
      end
      else
      for L68 := L34 downto L30 do begin
        for L6C := L2C downto L28 do begin
          U2 := F14.dep_007C126C(L68, L6C);
          if U2 <> nil then begin
            L180 := U2.dep_007CC1B8;
            L180.Y := 0;
            L18C := U2.dep_007CC45C;
            if dep_004A67B8(dep_004A3528(L180, L18C)) > F178 then begin
              LB0 := F4.F18.dep_0078EE24 * F174 - F174 / 2 + LAC;
              if F170 * 0.5 <= LB0 then begin
                U2.FCC.dep_007D23CC(True);
                U2.FCC.dep_007D23D8(dep_004A2338(U2.F44.dep_00890D28, dep_004A368C(U2.dep_007CC45C, LB0)));
              end;
            end;
            U2.FCC.dep_007D5C00;
          end;
        end;
        LAC := LAC - F170;
      end
    end else if not F60 then
      for L68 := 0 to dep_007B1F4C - 1 do F10.F8^[L68].FCC.dep_007D5C00;
  end else begin
    FA0 := False;
    FA1 := False;
  end;
  end;
  if F19C > 0 then
    for L68 := 0 to dep_007B1F4C - 1 do begin
      U2 := F10.F8^[L68];
      L204 := U2.F44.dep_00890D28;
      if U2.FCC.F44 > -1 then L210 := U2.FCC.dep_007D5A2C(U2.FCC.F44).F4 else L210 := U2.FCC.dep_007D5A2C(0).F4;
      if dep_007B5D74(L204, L210, L114) then begin
        dep_008FC414^.dep_007175F0(L7C, L204.X, L204.Z);
        if Abs(L7C - L204.Y) < 1 then LBC := 0 else LBC := 1;
        dep_008FC414^.dep_007175F0(L210.Y, L210.X, L210.Z);
        if dep_008FC414^.F68.dep_0073FA38(0, dep_004A27A4(L210, dep_008FC6BC^, 50), dep_004A27A4(L210, dep_008FC6BC^, -10), TObject(L24), L114) then LC0 := 1 else LC0 := 0;
        if F10C.F4.F5C.dep_007E5FA8.dep_007E580C(L204, L210, 1, LBC, LC0) then begin
          for L6C := U2.FCC.F44 - 1 downto 0 do U2.FCC.dep_007D5A8C(L6C);
          for L6C := 0 to F10C.F4.F5C.dep_007E5FA8.F1C.F8 - 1 do
            U2.FCC.dep_007D5A50(L6C, F10C.F4.F5C.dep_007E5FA8.F1C.dep_004A9D98(L6C));
          U2.FCC.dep_007D1D34(0);
          U2.FCC.dep_007D223C;
        end else begin
          U2.FCC.dep_007D1D34(0);
          U2.FCC.dep_007D223C;
        end;
      end;
    end;

end;

end.
