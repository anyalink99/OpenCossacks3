unit GB00771E0C;
interface
type
TV3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TV3;
TR16 = record A, B, C, D: Integer; end;
TM = procedure of object;
TV14 = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Byte;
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
  procedure V14(B: Boolean); virtual; abstract;
end;
TB0 = class(TV14)
  Pad1: array[0..$E8-$68-1] of Byte;
  FE8: TQuad;
end;
T11C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TR16;
  procedure dep_004E9A90(const R: TR16);
end;
T30 = packed class(TObject)
  Pad0: array[0..$110-5] of Byte;
  F110: Byte;
  F111: Byte;
  F112: Byte;
  Pad1: Byte;
  F114: Integer;
  Pad2: array[0..3] of Byte;
  F11C: T11C;
  Pad3: array[0..2] of Byte;
  F123: Word;
  F125: Byte;
  Pad4: array[0..$1A0-$126-1] of Byte;
  F1A0: Byte;
  procedure dep_004D274C(I: Integer);
  procedure dep_004D27B4(W: Word);
  procedure dep_004D27F0(B: Byte);
  procedure dep_004D2800(B: Byte);
  procedure dep_004D285C(B: Byte);
  procedure dep_004D286C(B: Byte);
end;
TP24 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  function V6: Integer; virtual; abstract;
  function V7: Integer; virtual; abstract;
end;
TP1 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TP24;
end;
T44 = class(TObject)
  procedure dep_00890D34(I: Integer; S: Single);
end;
T48 = class(TObject)
  procedure dep_00890C10(A, B, C: Single);
end;
T188 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  F48: T48;
  F4C: T48;
  Pad1: array[0..$A8-$50-1] of Byte;
  FA8: Integer;
  Pad2: array[0..$C8-$AC-1] of Byte;
  FC8: Byte;
  Pad3: array[0..$E0-$C9-1] of Byte;
  FE0: TM;
  procedure dep_004CE9E4(B: Byte);
  procedure dep_004CEA9C(S: Single);
  procedure dep_004CE8BC(S: Single);
  procedure dep_004CE890(S: Single);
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
end;
T184 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  F34: Integer;
  F38: Integer;
  procedure dep_004D2BC4(I: Integer);
  procedure dep_004D2BE8(I: Integer);
  procedure dep_004D2B84(O: T188);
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
  procedure V15(O: TObject); virtual; abstract;
  procedure V16(P: TP1); virtual; abstract;
end;
TA0 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TCC = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$CC-$A4-1] of Byte;
  FCC: TQuad;
  Pad2: array[0..$150-$FC-1] of Byte;
  F150: Byte;
  procedure dep_00818690(B: Byte);
end;
T10 = class(TObject)
  Pad0: array[0..$170-5] of Byte;
  F170: Boolean;
end;
TE0 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
end;
TB4 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TCC;
  Pad1: array[0..$E0-$D0-1] of Byte;
  FE0: TE0;
end;
T190 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Byte;
  procedure dep_004EB804(B: Byte);
end;
TC4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Byte;
  Pad1: array[0..$190-$A1-1] of Byte;
  F190: T190;
  function dep_0081C014: Byte;
end;
T144 = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Byte;
end;
T180 = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TB0;
  FB4: TB4;
  Pad1: array[0..$C4-$B8-1] of Byte;
  FC4: TC4;
  Pad2: array[0..$E8-$C8-1] of Byte;
  FE8: TV14;
  Pad3: array[0..$138-$EC-1] of Byte;
  F138: TV14;
  Pad4: array[0..$144-$13C-1] of Byte;
  F144: T144;
  Pad5: array[0..$14D-$148-1] of Byte;
  F14D: Byte;
  procedure dep_005DB274(B: Byte);
end;
T5C = class(TObject)
  procedure dep_004CFF0C;
end;
TH = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$180-$60-1] of Byte;
  F180: T180;
  F184: T184;
  F188: T188;
  Pad2: array[0..$204-$18C-1] of Byte;
  F204: Integer;
  F208: Integer;
  procedure dep_00771CFC;
  function dep_00771CE4: TH;
  procedure dep_0077621C;
  procedure dep_007763B4;
  procedure sub_00771E0C(P1: TP1; P2: T30; P10: TH; A2, A3: Byte);
end;
function dep_0043A1F4(A, B: Integer): Integer;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single);

implementation
procedure T11C.dep_004E9A90(const R: TR16); begin end;
procedure T30.dep_004D274C(I: Integer); begin end;
procedure T30.dep_004D27B4(W: Word); begin end;
procedure T30.dep_004D27F0(B: Byte); begin end;
procedure T30.dep_004D2800(B: Byte); begin end;
procedure T30.dep_004D285C(B: Byte); begin end;
procedure T30.dep_004D286C(B: Byte); begin end;
procedure T44.dep_00890D34(I: Integer; S: Single); begin end;
procedure T48.dep_00890C10(A, B, C: Single); begin end;
procedure T188.dep_004CE9E4(B: Byte); begin end;
procedure T188.dep_004CEA9C(S: Single); begin end;
procedure T188.dep_004CE8BC(S: Single); begin end;
procedure T188.dep_004CE890(S: Single); begin end;
procedure T184.dep_004D2BC4(I: Integer); begin end;
procedure T184.dep_004D2BE8(I: Integer); begin end;
procedure T184.dep_004D2B84(O: T188); begin end;
procedure TCC.dep_00818690(B: Byte); begin end;
procedure T190.dep_004EB804(B: Byte); begin end;
function TC4.dep_0081C014: Byte; begin Result := 0; end;
procedure T180.dep_005DB274(B: Byte); begin end;
procedure T5C.dep_004CFF0C; begin end;
procedure TX.dep_00771CFC; begin end;
function TX.dep_00771CE4: TH; begin Result := nil; end;
procedure TX.dep_0077621C; begin end;
procedure TX.dep_007763B4; begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_004A2188(var V: TV3; X, Y, Z: Single); begin end;

procedure TX.sub_00771E0C(P1: TP1; P2: T30; P10: TH; A2, A3: Byte);
var
  SA: Pointer absolute Self;
  PA1: Pointer absolute P1;
  PA2: Pointer absolute P2;
  LD: Boolean;
  L14, L18: Integer;
  B19, B1A, B1B, B1C, B1D, B1E, B1F, B20, B21, B22: Byte;
  L28, L2C: Integer;
  W2E: Word;
  B2F, B30: Byte;
  Quad: TQuad;
  Q90: TQuad;
  R: TR16;
  Z0: Integer;
  Z1: Integer;
begin
  Z0 := Z0;
  Z1 := Z1;
  if (F188 = nil) or (P1 = nil) or (F184 = nil) then Exit;
  LD := (F180 <> nil) and (F180.FB4 <> nil);
  L14 := F184.F34;
  L18 := F184.F38;
  if P2 <> nil then
  begin
    L2C := F184.F30.F114;
    R := F184.F30.F11C.F18;
    W2E := F184.F30.F123;
    B2F := F184.F30.F110;
    B19 := F184.F30.F112;
    B30 := F184.F30.F125;
    B1A := F184.F30.F111;
    F184.F30.dep_004D274C(P2.F114);
    F184.F30.F11C.dep_004E9A90(P2.F11C.F18);
    F184.F30.dep_004D27B4(P2.F123);
    F184.F30.dep_004D27F0(P2.F110);
    F184.F30.dep_004D2800(A2);
    F184.F30.dep_004D285C(P2.F125);
    F184.F30.dep_004D286C(A3);
  end;
  F184.dep_004D2BC4(P1.F24.V7);
  F184.dep_004D2BE8(P1.F24.V6);
  with F188 do
  begin
    B22 := FC8;
    L28 := FA8;
    dep_004CE9E4(3);
  end;
  F188.FE0 := dep_00771CFC;
  F180.FB4.FE0.F10.F170 := True;
  with F184 do
  begin
    F30.F1A0 := 2;
    dep_004D2B84(Self.F188);
  end;
  F188.V34;
  F188.dep_004CEA9C(0.1);
  F188.dep_004CE8BC(dep_0043A1F4(P1.F24.V7, P1.F24.V6) / 128 * 50);
  F188.dep_004CE890(dep_0043A1F4(F204, F208) shl 2);
  F188.F44.dep_00890D34(0, 0);
  F188.F44.dep_00890D34(1, dep_0043A1F4(F204, F208) * 3 - 10);
  F188.F44.dep_00890D34(2, 0);
  F188.F48.dep_00890C10(0, -1, 0);
  F188.F4C.dep_00890C10(0, 0, -1);
  if LD then
  begin
    with F180.FB4 do
    begin
      Q90 := FCC.FCC;
      dep_004A2188(Quad[0], -FCC.FA0.F4 div 2, 0, -FCC.FA0.F8 div 2);
      dep_004A2188(Quad[1], FCC.FA0.F4 div 2, 0, -FCC.FA0.F8 div 2);
      dep_004A2188(Quad[2], FCC.FA0.F4 div 2, 0, FCC.FA0.F8 div 2);
      dep_004A2188(Quad[3], -FCC.FA0.F4 div 2, 0, FCC.FA0.F8 div 2);
      FCC.FCC := Quad;
    end;
    F180.FB0.FE8 := Quad;
    B1B := F180.FC4.dep_0081C014;
    B21 := F180.F14D;
    B1C := F180.FC4.F190.F30;
    B1D := F180.F144.F104;
    B1E := F180.F138.F64;
    B1F := F180.FE8.F64;
    B20 := F180.FB4.FCC.F150;
    F180.F144.F104 := 0;
    F180.dep_005DB274(0);
    F180.FC4.F190.dep_004EB804(0);
    F180.FC4.FA0 := 0;
    F180.F138.V14(False);
    F180.FE8.V14(False);
    F180.FB4.FCC.dep_00818690(0);
  end;
  dep_0077621C;
  F180.FB0.V14(False);
  try
    if P10 <> nil then
      F184.V15(P10)
    else
      F184.V15(dep_00771CE4);
  except
    if (P10 <> nil) and (P10.F5C <> nil) then
      P10.F5C.dep_004CFF0C
    else if (dep_00771CE4 <> nil) and (dep_00771CE4.F5C <> nil) then
      dep_00771CE4.F5C.dep_004CFF0C
    else if F5C <> nil then
      F5C.dep_004CFF0C;
  end;
  F180.FB0.V14(True);
  dep_007763B4;
  F184.V16(P1);
  F188.FE0 := nil;
  F188.dep_004CE9E4(B22);
  F188.FA8 := L28;
  F188.V35;
  if LD then
  begin
    with F180 do
    begin
      FB4.FCC.FCC := Q90;
      FB0.FE8 := Q90;
      F144.F104 := B1D;
      FC4.FA0 := B1B;
      dep_005DB274(B21);
    end;
    F180.FC4.F190.dep_004EB804(B1C);
    F180.F138.V14(Boolean(B1E));
    F180.FE8.V14(Boolean(B1F));
    F180.FB4.FCC.dep_00818690(B20);
  end;
  F184.dep_004D2BC4(L14);
  F184.dep_004D2BE8(L18);
  if P2 <> nil then
  begin
    F184.F30.dep_004D274C(L2C);
    F184.F30.F11C.dep_004E9A90(R);
    F184.F30.dep_004D27B4(W2E);
    F184.F30.dep_004D27F0(B2F);
    F184.F30.dep_004D2800(B19);
    F184.F30.dep_004D285C(B30);
    F184.F30.dep_004D286C(B1A);
  end;
end;
end.
