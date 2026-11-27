unit GB004D02B4;
interface
uses GC004D02B4;
type
TV4 = array[0..3] of Single;
TC4 = record R, G, B, A: Integer; end;
TVec4i = record X, Y, W, H: Integer; end;
TM64 = array[0..15] of Single;
TM96 = array[0..23] of Single;
TSt = class(TObject)
  procedure dep_0088FA20;
  procedure dep_0088F2D0(P: TObject);
  procedure dep_0088F0F0(S: Byte);
  procedure dep_0088F148(S: Byte);
  procedure dep_0088FB34(S: Byte; F: Single);
  procedure dep_0088F318(P: TObject);
end;
TRCI = record
  F0: TObject;
  F4: TObject;
  F8: TV4;
  F18: TV4;
  F28: TV4;
  F38: Pointer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  Pad0: array[0..$60-$48-1] of Byte;
  F60: Byte;
  F61: Byte;
  F62: Byte;
  Pad1: Byte;
  F64: TSt;
  F68: TV4;
  F78: TV4;
  F88: Integer;
  F8C: Single;
  F90: TM96;
  FF0: TV4;
  F100: Boolean;
  F101: Boolean;
  F102: Boolean;
  Pad2: array[0..$108-$103-1] of Byte;
end;
TImg = class(TObject)
  procedure I0; virtual; abstract;
  procedure I1; virtual; abstract;
  procedure I2; virtual; abstract;
  procedure I3; virtual; abstract;
  procedure I4; virtual; abstract;
  procedure I5; virtual; abstract;
  function V6: Integer; virtual; abstract;
  function V7: Integer; virtual; abstract;
  procedure I8; virtual; abstract;
  procedure I9; virtual; abstract;
  procedure I10; virtual; abstract;
  procedure I11; virtual; abstract;
  class function V12: Cardinal; virtual; abstract;
end;
TTex = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TImg;
  Pad1: array[0..$68-$28-1] of Byte;
  F68: procedure of object;
  procedure W0; virtual; abstract;
  procedure W1; virtual; abstract;
  procedure W2; virtual; abstract;
  procedure W3; virtual; abstract;
  procedure W4; virtual; abstract;
  function V5: Cardinal; virtual; abstract;
  function dep_004ED140: Boolean;
  procedure dep_004ED0D8;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
  procedure dep_004EC794(var R: TRCI);
  procedure dep_004ECB24(var R: TRCI);
end;
TFB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C1B84;
  procedure dep_004C18C0(T, H: Cardinal; W, Hh, F, Z: Integer);
end;
TR1 = class(TObject)
  procedure dep_004BEB0C;
end;
TR0 = class(TObject)
  function dep_004BEA50: TR1;
end;
TR2 = class(TObject)
  procedure dep_004B0304;
end;
TCam = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TCam;
  Pad1: array[0..$5C-$50-1] of Byte;
  F5C: Integer;
  Pad2: array[0..$A4-$60-1] of Byte;
  FA4: Single;
  FA8: Single;
  Pad3: array[0..$B0-$AC-1] of Byte;
  FB0: Integer;
  Pad4: array[0..$B8-$B4-1] of Byte;
  FB8: TV4;
end;
TCamP = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TV4;
end;
TOwn = class(TObject)
  procedure dep_004CBD38(var R: TRCI);
end;
TO12C = class(TObject)
  procedure dep_004D0CB4(B: Boolean);
end;
TO11C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
end;
TO24 = class(TObject)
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
end;
TBuf = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TSt;
  Pad1: array[0..$24-$1C-1] of Byte;
  F24: TO24;
  Pad2: array[0..$68-$28-1] of Byte;
  F68: Integer;
  Pad3: array[0..$F0-$6C-1] of Byte;
  FF0: TV4;
  F100: TC4;
  F110: Boolean;
  F111: Boolean;
  Pad4: array[0..$114-$112-1] of Byte;
  F114: Integer;
  F118: Single;
  F11C: TO11C;
  Pad5: array[0..$123-$120-1] of Byte;
  F123: set of 0..7;
  F124: Integer;
  F128: Integer;
  F12C: TO12C;
  Pad6: array[0..$13C-$130-1] of Byte;
  F13C: TCam;
  function dep_004D200C(const C: TC4; X: Integer; Z: Integer): TR0;
  function dep_004D1FBC: TR2;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TOwn;
  Pad1: array[0..$50-$3C-1] of Byte;
  F50: TBuf;
  F54: Byte;
  F55: Byte;
  Pad2: array[0..$60-$56-1] of Byte;
  F60: Integer;
  procedure sub_004D02B4(P1: TTex; P2: TFB; S1: TBuf; S2, S3: Integer; S4: Byte; S5: TOwn);
end;
function dep_004F20C4(A: Integer; B: Single): TVec4i;
procedure dep_004039EC(var X; Count: Integer; Value: Byte);
procedure dep_004AFC34(T, L, I, W, H, B, F, Ty: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC5C(R, G, B, A: Integer); stdcall;
procedure dep_004AFBC4(PName: Cardinal; P: Pointer); stdcall;
procedure dep_004D08BC(A, B: Integer);
procedure dep_004AFB24(V: TVec4i); stdcall;
procedure dep_004A3418(var V: TV4);
function dep_004A2A94(const A, B: TV4): TV4;
function dep_004D027C: TM64;
function dep_004A7D00(const M: TM64): TM96;
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall;
implementation
function dep_004F20C4(A: Integer; B: Single): TVec4i; begin end;
procedure dep_004039EC(var X; Count: Integer; Value: Byte); begin end;
procedure dep_004AFC34(T, L, I, W, H, B, F, Ty: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC5C(R, G, B, A: Integer); stdcall; begin end;
procedure dep_004AFBC4(PName: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004D08BC(A, B: Integer); begin end;
procedure dep_004AFB24(V: TVec4i); stdcall; begin end;
procedure dep_004A3418(var V: TV4); begin end;
function dep_004A2A94(const A, B: TV4): TV4; begin end;
function dep_004D027C: TM64; begin end;
function dep_004A7D00(const M: TM64): TM96; begin end;
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall; begin end;
procedure TSt.dep_0088FA20; begin end;
procedure TSt.dep_0088F2D0(P: TObject); begin end;
procedure TSt.dep_0088F0F0(S: Byte); begin end;
procedure TSt.dep_0088F148(S: Byte); begin end;
procedure TSt.dep_0088FB34(S: Byte; F: Single); begin end;
procedure TSt.dep_0088F318(P: TObject); begin end;
function TTex.dep_004ED140: Boolean; begin Result := False; end;
procedure TTex.dep_004ED0D8; begin end;
function TTex.dep_004ED28C: Integer; begin Result := 0; end;
function TTex.dep_004ED284: Boolean; begin Result := False; end;
procedure TTex.dep_004EC794(var R: TRCI); begin end;
procedure TTex.dep_004ECB24(var R: TRCI); begin end;
procedure TFB.dep_004C1B84; begin end;
procedure TFB.dep_004C18C0(T, H: Cardinal; W, Hh, F, Z: Integer); begin end;
procedure TR1.dep_004BEB0C; begin end;
function TR0.dep_004BEA50: TR1; begin Result := nil; end;
procedure TR2.dep_004B0304; begin end;
procedure TOwn.dep_004CBD38(var R: TRCI); begin end;
procedure TO12C.dep_004D0CB4(B: Boolean); begin end;
function TBuf.dep_004D200C(const C: TC4; X: Integer; Z: Integer): TR0; begin Result := nil; end;
function TBuf.dep_004D1FBC: TR2; begin Result := nil; end;
procedure TX.sub_004D02B4(P1: TTex; P2: TFB; S1: TBuf; S2, S3: Integer; S4: Byte; S5: TOwn);
var
  Hnd: Integer;
  Tgt: Cardinal;
  L14: Integer;
  L18: Integer;
  L1C: TCam;
  Rci: TRCI;
  L134: TV4;
  VP: TVec4i;
begin
  VP := dep_004F20C4(S1.F114, S1.F118);
  F60 := 0;
  S1.F24.V18;
  F50 := S1;
  dep_004039EC(Rci, $108, 0);
  Rci.F0 := Self;
  Rci.F4 := S1;
  Rci.F61 := F54;
  Rci.F62 := F55;
  Rci.F100 := S1.F110;
  Rci.F60 := S4;
  Rci.FF0 := F50.F11C.F18;
  Rci.F64 := S1.F18;
  Rci.F64.dep_0088FA20;
  if not P1.dep_004ED140 then
    if Assigned(P1.F68) then
      P1.V5
    else
    begin
      P1.dep_004ED0D8;
      Tgt := P1.F24.V12;
      Hnd := P1.dep_004ED28C;
      dep_004AFC34(Tgt, 0, Hnd, P1.F24.V7, P1.F24.V6, 0, $1908, $1401, nil);
      if P1.dep_004ED284 then
        dep_00902C00(Tgt);
      P2.dep_004C1B84;
      P2.dep_004C18C0(Tgt, P1.V5, P1.F24.V7, P1.F24.V6, P2.F10, 0);
    end;
  Rci.F64.dep_0088F2D0(P2);
  dep_004AFC5C(S1.F100.R, S1.F100.G, S1.F100.B, S1.F100.A);
  S1.dep_004D200C(S1.F100, S1.F128, 0).dep_004BEA50.dep_004BEB0C;
  L18 := S1.F13C.F5C;
  dep_004AFBC4($D31, @L14);
  dep_004D08BC(L18, L14);
  if S1.F111 then
  begin
    Rci.F64.dep_0088F0F0(7);
    S1.F12C.dep_004D0CB4(True);
  end
  else
    Rci.F64.dep_0088F148(7);
  dep_004AFB24(VP);
  S1.dep_004D1FBC.dep_004B0304;
  L1C := S1.F13C;
  Rci.F8 := S1.FF0;
  Rci.F18 := L1C.FB8;
  dep_004A3418(Rci.F18);
  Rci.F18[3] := 0;
  L134 := dep_004A2A94(Rci.F18, TCamP(L1C.F4C).F1C);
  Rci.F28 := dep_004A2A94(L134, Rci.F18);
  dep_004A3418(Rci.F28);
  Rci.F68 := Rci.F8;
  Rci.F78 := Rci.F18;
  Rci.F88 := L1C.FB0;
  Rci.F8C := L1C.FA8 + L1C.FA4;
  Rci.F90 := dep_004A7D00(dep_004D027C);
  Rci.F3C := S2;
  Rci.F40 := S3;
  Rci.F44 := S1.F128;
  Rci.F38 := @S1.F68;
  Rci.F101 := False;
  Rci.F102 := (6 in S1.F123) or (Rci.F60 = 1);
  if Rci.F102 then
    dep_004AFB34(False, False, False, False)
  else
    dep_004AFB34(True, True, True, True);
  if S5 = nil then
    F38.dep_004CBD38(Rci)
  else
    S5.dep_004CBD38(Rci);
  Rci.F64.dep_0088F148(2);
  Rci.F64.dep_0088F148($14);
  Rci.F64.dep_0088F148($16);
  Rci.F64.dep_0088F0F0(0);
  Rci.F64.dep_0088FB34(5, 0);
  Rci.F64.dep_0088F318(P2);
  if P1.dep_004ED284 then
  begin
    P1.dep_004EC794(Rci);
    dep_00902C00(P1.F24.V12);
    P1.dep_004ECB24(Rci);
  end;
end;
end.
