unit GB005756B4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..3] of TVec4;
TVec3Arr = array[0..100000] of TVec3;
PVec3Arr = ^TVec3Arr;
TIntArr = array[0..100000] of Integer;
PIntArr = ^TIntArr;
PVec4 = ^TVec4;
TA = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: PVec3Arr;
end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PIntArr;
end;
TT = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TB;
  F20: Integer;
  F24: TA;
end;
T40 = class(TObject)
  function dep_00509074(A: Integer): TT;
end;
TR = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TA;
  F10: TA;
  Pad1: array[0..$40-$14-1] of Byte;
  F40: T40;
  procedure W0; virtual; abstract;
  procedure W1; virtual; abstract;
  procedure W2; virtual; abstract;
  procedure W3; virtual; abstract;
  procedure W4; virtual; abstract;
  procedure W5; virtual; abstract;
  procedure W6; virtual; abstract;
  procedure W7; virtual; abstract;
  procedure W8; virtual; abstract;
  procedure W9; virtual; abstract;
  procedure W10; virtual; abstract;
  procedure W11; virtual; abstract;
  procedure W12; virtual; abstract;
  procedure W13; virtual; abstract;
  procedure W14; virtual; abstract;
  procedure W15; virtual; abstract;
  procedure W16; virtual; abstract;
  procedure W17; virtual; abstract;
  procedure W18; virtual; abstract;
  procedure W19; virtual; abstract;
  procedure W20; virtual; abstract;
  procedure W21; virtual; abstract;
  procedure W22; virtual; abstract;
  procedure W23; virtual; abstract;
  procedure W24; virtual; abstract;
  function W25: Integer; virtual; abstract;
end;
TV = class(TObject)
  function dep_004FB2F0(A: Pointer): TR;
end;
T50 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TVec4;
end;
TE0 = class(TObject)
  F4: Integer;
  F8: Single;
  FC: Integer;
  F10: Integer;
end;
TGL1 = procedure(P: Pointer); stdcall;
TGL5 = procedure(T: Cardinal; S, U, R, Q: Single); stdcall;
TX = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: T50;
  Pad1: array[0..$E0-$54-1] of Byte;
  FE0: TE0;
  Pad2: array[0..$EC-$E4-1] of Byte;
  FEC: Pointer;
  Pad3: array[0..$120-$F0-1] of Byte;
  F120: Single;
  F124: Single;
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
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V41; virtual; abstract;
  procedure V42; virtual; abstract;
  procedure V43; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V45; virtual; abstract;
  procedure V46; virtual; abstract;
  function V47: TV; virtual; abstract;
  procedure sub_005756B4(const P1: TVec3; const P2, A1: TVec4);
end;
var
  dep_008FB9EC: PVec4;
  dep_008FC144: ^Integer;
  dep_008FCC74: ^Integer;
function dep_004A2A94(const A, B: TVec4): TVec4;
procedure dep_004A36F8(const V: TVec4; S: Single; var R: TVec4);
procedure dep_004A229C(var R: TVec4; const V: TVec3);
procedure dep_004A4A04(var R: TVec3; const V: TVec3; const M: TMat);
procedure dep_004A4964(var R: TVec3; const V: TVec3; const M: TMat);
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
implementation
function T40.dep_00509074(A: Integer): TT; begin end;
function TV.dep_004FB2F0(A: Pointer): TR; begin end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
procedure dep_004A36F8(const V: TVec4; S: Single; var R: TVec4); begin end;
procedure dep_004A229C(var R: TVec4; const V: TVec3); begin end;
procedure dep_004A4A04(var R: TVec3; const V: TVec3; const M: TMat); begin end;
procedure dep_004A4964(var R: TVec3; const V: TVec3; const M: TMat); begin end;
procedure dep_004AFD94(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure TX.sub_005756B4(const P1: TVec3; const P2, A1: TVec4);
var
  Base: Integer;
  PN, PV, PT: PVec3Arr;
  PIdx: PIntArr;
  Ang: Single;
  V1, V2: TVec3;
  M, M2: TMat;
  Q: TVec4;
  R: TR;
  T: TT;
  I, K: Integer;
begin
  Ang := FE0.F8 * 2 * Pi;
  Q := F50.F1C;
  dep_004A36F8(dep_004A2A94(A1, P2), Q.X, M[0]);
  dep_004A36F8(A1, Q.Y, M[1]);
  dep_004A36F8(P2, Q.Z, M[2]);
  dep_004A229C(M[3], P1);
  M2 := M;
  M2[3] := dep_008FB9EC^;
  R := V47.dep_004FB2F0(FEC);
  with FE0 do
  begin
    Base := FC;
    Inc(FC);
    Inc(F10, R.W25);
  end;
  PN := R.FC.F24;
  PV := R.F10.F24;
  T := R.F40.dep_00509074(0);
  PT := T.F24.F24;
  PIdx := T.F1C.F24;
  for I := 0 to T.F1C.F8 - 1 do
  begin
    TGL1(dep_008FC144^ + 0)(@PT^[I]);
    K := PIdx^[I];
    TGL5(dep_008FCC74^ + 0)($84C1, F124, F120, Ang, Base + K);
    dep_004A4A04(V1, PV^[K], M2);
    dep_004A4964(V2, PN^[K], M);
    dep_004AFD94(@V1);
    dep_004AFE9C(@V2);
  end;
end;
end.
