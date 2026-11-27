unit GB0081E438;
interface
uses GC0081E438;
type
TS8 = set of 0..7;
TS32 = set of 0..31;
TL2 = array[0..1] of Cardinal;
TGL = class(TObject)
  Pad0: array[4..$8B] of Byte;
  F8C: TS32;
  Pad2: array[$90..$13F] of Byte;
  F140: Single;
  F144: Single;
  procedure dep_0088F2D0(T: TObject);
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088FC48(A, B: Single);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088F1B8(O: TObject; var P; S: TObject);
  procedure dep_0088F244(O: TObject; var P);
  procedure dep_0088F0E0(A: Byte; B: Boolean);
  procedure dep_0088F318(T: TObject);
end;
TP = packed record
  Pad0: array[0..$3B] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[$44..$63] of Byte;
  F64: TGL;
  Pad2: array[$68..$101] of Byte;
  F102: Boolean;
end;
TR = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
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
  procedure V38(var P: TP; A: Boolean; B: Boolean); virtual;
end;
TH = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Cardinal;
end;
TD004C151C = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Cardinal;
  Pad1: array[$C..$F] of Byte;
  F10: Integer;
  constructor dep_004C151C;
  procedure dep_004C1A40(T: Integer; H: Cardinal; A, B, C, D: Integer);
  procedure dep_004C18C0(T: Integer; H: Cardinal; A, B, C, D: Integer);
  procedure dep_004C15A4(N: Integer; const L: TL2);
end;
TD004C151CC = class of TD004C151C;
TQ = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: Boolean;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(B: Byte);
end;
{$A1}
TX = class(TObject)
  Pad0: array[4..$A3] of Byte;
  FA4: TH;
  FA8: TH;
  FAC: Boolean;
  Pad1: array[$AD..$AF] of Byte;
  FB0: TD004C151C;
  FB4: Integer;
  FB8: Integer;
  Pad2: array[$BC..$C0] of Byte;
  FC1: Boolean;
  Pad3: array[$C2..$CB] of Byte;
  FCC: Single;
  FD0: Single;
  Pad4: array[$D4..$F3] of Byte;
  FF4: array[0..15] of Single;
  F134: array[0..15] of Single;
  Pad5: array[$174..$18B] of Byte;
  F18C: Boolean;
  Pad6: array[$18D..$18F] of Byte;
  F190: TQ;
  Pad7: array[$194..$197] of Byte;
  F198: TR;
  Pad8: array[$19C..$1A3] of Byte;
  F1A4: TR;
  procedure dep_0081C518(A, B: Integer);
  procedure dep_0081C3AC;
  procedure dep_0081C04C;
  function dep_0081C5D8(I: Integer): Integer;
  procedure dep_0081D88C(var P: TP);
  procedure dep_0081E3FC(var P: TP);
  procedure sub_0081E438(var P: TP);
end;
{$A8}
var
  dep_004BF7C0: TD004C151CC;
procedure dep_004AFBBC(N: Cardinal; D: Pointer); stdcall;
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall;
procedure dep_004AFB1C(M: Cardinal); stdcall;
procedure dep_004AFB0C(T, H: Cardinal); stdcall;
procedure dep_004AFB44(T, L, XO, YO, X, Y, W, H: Integer); stdcall;
implementation
procedure dep_004AFBBC(N: Cardinal; D: Pointer); stdcall; begin end;
procedure dep_004AFB34(R, G, B, A: ByteBool); stdcall; begin end;
procedure dep_004AFB1C(M: Cardinal); stdcall; begin end;
procedure dep_004AFB0C(T, H: Cardinal); stdcall; begin end;
procedure dep_004AFB44(T, L, XO, YO, X, Y, W, H: Integer); stdcall; begin end;
procedure TGL.dep_0088F2D0(T: TObject); begin end;
procedure TGL.dep_0088EFE8(B: Byte); begin end;
procedure TGL.dep_0088FC48(A, B: Single); begin end;
procedure TGL.dep_0088EF90(B: Byte); begin end;
procedure TGL.dep_0088F1B8(O: TObject; var P; S: TObject); begin end;
procedure TGL.dep_0088F244(O: TObject; var P); begin end;
procedure TGL.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TGL.dep_0088F318(T: TObject); begin end;
procedure TR.V0; begin end; procedure TR.V1; begin end; procedure TR.V2; begin end; procedure TR.V3; begin end;
procedure TR.V4; begin end; procedure TR.V5; begin end; procedure TR.V6; begin end; procedure TR.V7; begin end;
procedure TR.V8; begin end; procedure TR.V9; begin end; procedure TR.V10; begin end; procedure TR.V11; begin end;
procedure TR.V12; begin end; procedure TR.V13; begin end; procedure TR.V14; begin end; procedure TR.V15; begin end;
procedure TR.V16; begin end; procedure TR.V17; begin end; procedure TR.V18; begin end; procedure TR.V19; begin end;
procedure TR.V20; begin end; procedure TR.V21; begin end; procedure TR.V22; begin end; procedure TR.V23; begin end;
procedure TR.V24; begin end; procedure TR.V25; begin end; procedure TR.V26; begin end; procedure TR.V27; begin end;
procedure TR.V28; begin end; procedure TR.V29; begin end; procedure TR.V30; begin end; procedure TR.V31; begin end;
procedure TR.V32; begin end; procedure TR.V33; begin end; procedure TR.V34; begin end; procedure TR.V35; begin end;
procedure TR.V36; begin end; procedure TR.V37; begin end;
procedure TR.V38(var P: TP; A: Boolean; B: Boolean); begin end;
constructor TD004C151C.dep_004C151C; begin end;
procedure TD004C151C.dep_004C1A40(T: Integer; H: Cardinal; A, B, C, D: Integer); begin end;
procedure TD004C151C.dep_004C18C0(T: Integer; H: Cardinal; A, B, C, D: Integer); begin end;
procedure TD004C151C.dep_004C15A4(N: Integer; const L: TL2); begin end;
function TQ.dep_0085AAE4: Boolean; begin Result := False; end;
procedure TQ.dep_0085AB7C(B: Byte); begin end;
procedure TX.dep_0081C518(A, B: Integer); begin end;
procedure TX.dep_0081C3AC; begin end;
procedure TX.dep_0081C04C; begin end;
function TX.dep_0081C5D8(I: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0081D88C(var P: TP); begin end;
procedure TX.dep_0081E3FC(var P: TP); begin end;
procedure TX.sub_0081E438(var P: TP);
var
  L: TL2;
  V140, V144: Single;
  B102, C8C, C8D, C8F: Boolean;
begin
  dep_004AFBBC($BA7, @FF4);
  dep_004AFBBC($BA6, @F134);
  if FC1 then
  begin
    dep_0081C518(FB4, FB8);
    if F18C or (FA4 = nil) or (FA4.F8 = 0) or (FB0 = nil) or (FB0.F8 = 0) then
    begin
      dep_0081C3AC;
      dep_0081C04C;
    end;
    if FB0 = nil then
      FB0 := dep_004BF7C0.dep_004C151C;
    if FAC then
    begin
      if FB0.F8 = 0 then
        FB0.dep_004C1A40($DE1, FA4.F8, FA8.F8, FB4, FB8, FB0.F10);
      P.F64.dep_0088F2D0(FB0);
      L[0] := $8CE0;
      L[1] := $8D00;
      FB0.dep_004C15A4(2, L);
    end
    else
    begin
      if FB0.F8 = 0 then
        FB0.dep_004C18C0($DE1, FA4.F8, FB4, FB8, FB0.F10, 1);
      P.F64.dep_0088F2D0(FB0);
    end;
  end
  else
  begin
    dep_0081C518(dep_0081C5D8(P.F3C), dep_0081C5D8(P.F40));
    if F18C or (FA4 = nil) or (FA4.F8 = 0) then
    begin
      dep_0081C3AC;
      dep_0081C04C;
    end;
  end;
  dep_0081D88C(P);
  C8C := 4 in P.F64.F8C;
  C8D := 8 in P.F64.F8C;
  V140 := P.F64.F140;
  V144 := P.F64.F144;
  C8F := 26 in P.F64.F8C;
  P.F64.dep_0088EFE8(4);
  P.F64.dep_0088EFE8(8);
  P.F64.dep_0088FC48(FCC, FD0);
  P.F64.dep_0088EF90($1A);
  dep_004AFB34(False, False, False, False);
  if FC1 then
    dep_004AFB1C($100);
  B102 := P.F102;
  P.F102 := True;
  F1A4.V38(P, True, True);
  if F190.F30 and F190.dep_0085AAE4 then
  begin
    F190.dep_0085AB7C(2);
    P.F64.dep_0088F1B8(F190, P, Self);
  end;
  F198.V38(P, True, True);
  if F190.F30 and F190.dep_0085AAE4 then
    P.F64.dep_0088F244(F190, P);
  P.F102 := B102;
  if not FC1 then
  begin
    dep_00902170($84C3);
    dep_004AFB0C($DE1, FA4.F8);
    dep_004AFB44($DE1, 0, 0, 0, 0, 0, FB4, FB8);
  end;
  dep_004AFB34(True, True, True, True);
  P.F64.dep_0088F0E0($1A, C8F);
  P.F64.dep_0088FC48(V140, V144);
  P.F64.dep_0088F0E0(8, C8D);
  P.F64.dep_0088F0E0(4, C8C);
  dep_0081E3FC(P);
  if FC1 then
    P.F64.dep_0088F318(FB0)
  else
    dep_004AFB1C($100);
end;
end.
