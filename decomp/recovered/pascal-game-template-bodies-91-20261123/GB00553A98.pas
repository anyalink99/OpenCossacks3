unit GB00553A98;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVecArr = array[0..0] of TVec3;
PVecArr = ^TVecArr;
TPVecArr = array[0..0] of PVecArr;
PPVecArr = ^TPVecArr;
TFace = record A, B, C: Integer; U0, V0, U1, V1, U2, V2: Single; end;
TFaces = array[0..0] of TFace;
PFaces = ^TFaces;
TLst = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure SetCount(N: Integer); virtual; abstract;
  procedure dep_004A9C10(const V: TVec3);
end;
TL = class(TObject)
  F04: Integer;
  F08: Integer;
  F0C: Integer;
  Pad0: array[0..$18-$10-1] of Byte;
  F18: Pointer;
  F1C: PPVecArr;
  F20: PFaces;
  constructor dep_0055037C;
  function dep_00550448(const S: string): Boolean;
end;
TLC = class of TL;
T60 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  F0C: Integer;
end;
TM = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: TObject;
  F44: Byte;
  Pad1: array[0..$60-$45-1] of Byte;
  F60: T60;
  constructor dep_004F8E8C(AOwner: TObject);
  procedure dep_004F938C(P: Pointer);
  procedure dep_004FB848(B: Integer);
end;
TMC = class of TM;
TGr = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  F0C: string;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TLst;
  Pad2: array[0..$24-$20-1] of Byte;
  F24: TLst;
  constructor dep_005060A0(AOwner: TObject);
  procedure dep_00508954(A: Integer; B, C: Single);
end;
TGrC = class of TGr;
TFr = class(TObject)
  F04: Integer;
  F08: string;
  F0C: TLst;
  constructor dep_004FB588(AOwner: TObject);
  procedure dep_004F75BC(A: TObject; B, C: Integer);
end;
TFrC = class of TFr;
TOw = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94; virtual; abstract;
  procedure V98; virtual; abstract;
  procedure V9C; virtual; abstract;
  procedure VA0; virtual; abstract;
  procedure VA4; virtual; abstract;
  procedure VA8; virtual; abstract;
  procedure VAC; virtual; abstract;
  procedure VB0; virtual; abstract;
  procedure VB4; virtual; abstract;
  procedure VB8; virtual; abstract;
  function GetOwner: TObject; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Integer;
  function dep_005091FC: TOw;
  procedure sub_00553A98(const FileName: string);
end;
var dep_008F6210: Boolean;
dep_008F620C: TL;
dep_00550324: TLC;
dep_004F6368: TMC;
dep_004F68EC: TGrC;
dep_004F617C: TFrC;
dep_00550AE4: TClass;
function dep_0040C758(V: Integer): string;
implementation
procedure TLst.dep_004A9C10(const V: TVec3); begin end;
constructor TL.dep_0055037C; begin end;
function TL.dep_00550448(const S: string): Boolean; begin Result := False; end;
constructor TM.dep_004F8E8C(AOwner: TObject); begin end;
procedure TM.dep_004F938C(P: Pointer); begin end;
procedure TM.dep_004FB848(B: Integer); begin end;
constructor TGr.dep_005060A0(AOwner: TObject); begin end;
procedure TGr.dep_00508954(A: Integer; B, C: Single); begin end;
constructor TFr.dep_004FB588(AOwner: TObject); begin end;
procedure TFr.dep_004F75BC(A: TObject; B, C: Integer); begin end;
function TX.dep_005091FC: TOw; begin Result := nil; end;
function dep_0040C758(V: Integer): string; begin end;
procedure TX.sub_00553A98(const FileName: string);
var J: Integer; L: TL; M: TM; G: TGr; F: TFr; I: Integer; Own: TObject;
begin
  if dep_008F6210 then
  begin
    if dep_008F620C = nil then
      dep_008F620C := dep_00550324.dep_0055037C;
    L := dep_008F620C;
  end
  else
    L := dep_00550324.dep_0055037C;
  L.dep_00550448(FileName);
  try
    Own := dep_005091FC.GetOwner;
    M := dep_004F6368.dep_004F8E8C(Own);
    M.dep_004F938C(L.F18);
    if dep_005091FC is dep_00550AE4 then
      dep_005091FC;
    M.F44 := 2;
    G := dep_004F68EC.dep_005060A0(M.F40);
    G.F0C := '';
    G.F1C.SetCount(L.F0C * 3);
    G.F24.SetCount(L.F0C * 3);
    for I := 0 to L.F0C - 1 do
      with L.F20[I] do
      begin
        G.dep_00508954(A, U0, -V0);
        G.dep_00508954(B, U1, -V1);
        G.dep_00508954(C, U2, -V2);
      end;
    for I := 0 to L.F04 - 1 do
      if I mod F10 = 0 then
      begin
        F := dep_004F617C.dep_004FB588(M.F60);
        F.F08 := dep_0040C758(I);
        F.F0C.SetCount(L.F08);
        for J := 0 to L.F08 - 1 do
          F.F0C.dep_004A9C10(L.F1C[I][J]);
        F.dep_004F75BC(G.F1C, 0, 0);
      end;
    if M.F60.F0C > 0 then
      M.dep_004FB848(0);
  finally
    if not dep_008F6210 then
      L.Free;
  end;
end;
end.
