unit GB00553D2C;
interface
type
TRec12 = record
  A, B, C: Integer;
end;
TRecArr = array[0..0] of TRec12;
PRecArr = ^TRecArr;
TRows = array[0..0] of PRecArr;
PRows = ^TRows;
TEl = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TObject;
end;
TList2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00509074(I: Integer): TEl;
end;
TItem = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TList2;
  Pad1: array[$44..$5F] of Byte;
  F60: TObject;
end;
TC004F6368 = class(TItem)
end;
TList47 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004FB2F0(I: Integer): TItem;
  function dep_004FB0C0: Integer;
end;
TOwner = class(TObject)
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
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  function V47: TList47; virtual;
end;
TFC = class(TObject)
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
  procedure W12; virtual;
  procedure W13; virtual;
  procedure W14; virtual;
  procedure W15; virtual;
  procedure W16(N: Integer); virtual;
  procedure dep_004A9C10(const R: TRec12);
end;
TD004FB588 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TFC;
  constructor dep_004FB588(P: TObject);
  procedure dep_004F75BC(A: TObject; B, C: Integer);
end;
TD004FB588C = class of TD004FB588;
TD0055037C = class(TObject)
  F4, F8: Integer;
  Pad0: array[$C..$1B] of Byte;
  F1C: PRows;
  constructor dep_0055037C;
  procedure dep_00550448(A: TObject);
end;
TD0055037CC = class of TD0055037C;
TV = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure sub_00553D2C(A: TObject);
  function dep_005091FC: TOwner;
end;
var
  dep_00550324: TD0055037CC;
  dep_004F617C: TD004FB588C;
  dep_008F620C: TD0055037C;
  dep_008F6210: Boolean;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TOwner.V0; begin end;
procedure TOwner.V1; begin end;
procedure TOwner.V2; begin end;
procedure TOwner.V3; begin end;
procedure TOwner.V4; begin end;
procedure TOwner.V5; begin end;
procedure TOwner.V6; begin end;
procedure TOwner.V7; begin end;
procedure TOwner.V8; begin end;
procedure TOwner.V9; begin end;
procedure TOwner.V10; begin end;
procedure TOwner.V11; begin end;
procedure TOwner.V12; begin end;
procedure TOwner.V13; begin end;
procedure TOwner.V14; begin end;
procedure TOwner.V15; begin end;
procedure TOwner.V16; begin end;
procedure TOwner.V17; begin end;
procedure TOwner.V18; begin end;
procedure TOwner.V19; begin end;
procedure TOwner.V20; begin end;
procedure TOwner.V21; begin end;
procedure TOwner.V22; begin end;
procedure TOwner.V23; begin end;
procedure TOwner.V24; begin end;
procedure TOwner.V25; begin end;
procedure TOwner.V26; begin end;
procedure TOwner.V27; begin end;
procedure TOwner.V28; begin end;
procedure TOwner.V29; begin end;
procedure TOwner.V30; begin end;
procedure TOwner.V31; begin end;
procedure TOwner.V32; begin end;
procedure TOwner.V33; begin end;
procedure TOwner.V34; begin end;
procedure TOwner.V35; begin end;
procedure TOwner.V36; begin end;
procedure TOwner.V37; begin end;
procedure TOwner.V38; begin end;
procedure TOwner.V39; begin end;
procedure TOwner.V40; begin end;
procedure TOwner.V41; begin end;
procedure TOwner.V42; begin end;
procedure TOwner.V43; begin end;
procedure TOwner.V44; begin end;
procedure TOwner.V45; begin end;
procedure TOwner.V46; begin end;
function TOwner.V47: TList47; begin Result := nil; end;
procedure TFC.W0; begin end;
procedure TFC.W1; begin end;
procedure TFC.W2; begin end;
procedure TFC.W3; begin end;
procedure TFC.W4; begin end;
procedure TFC.W5; begin end;
procedure TFC.W6; begin end;
procedure TFC.W7; begin end;
procedure TFC.W8; begin end;
procedure TFC.W9; begin end;
procedure TFC.W10; begin end;
procedure TFC.W11; begin end;
procedure TFC.W12; begin end;
procedure TFC.W13; begin end;
procedure TFC.W14; begin end;
procedure TFC.W15; begin end;
procedure TFC.W16(N: Integer); begin end;
procedure TFC.dep_004A9C10(const R: TRec12); begin end;
function TList2.dep_00509074(I: Integer): TEl; begin Result := nil; end;
function TList47.dep_004FB2F0(I: Integer): TItem; begin Result := nil; end;
function TList47.dep_004FB0C0: Integer; begin Result := 0; end;
constructor TD004FB588.dep_004FB588(P: TObject); begin end;
procedure TD004FB588.dep_004F75BC(A: TObject; B, C: Integer); begin end;
constructor TD0055037C.dep_0055037C; begin end;
procedure TD0055037C.dep_00550448(A: TObject); begin end;
function TV.dep_005091FC: TOwner; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
procedure TV.sub_00553D2C(A: TObject);
var Ld: TD0055037C; L, I, J, K: Integer; Obj: TD004FB588;
begin
  if dep_008F6210 then begin
    if dep_008F620C = nil then dep_008F620C := dep_00550324.dep_0055037C;
    Ld := dep_008F620C;
  end else Ld := dep_00550324.dep_0055037C;
  Ld.dep_00550448(A);
  for I := 0 to dep_005091FC.V47.FC - 1 do
    if dep_005091FC.V47.dep_004FB2F0(I) is TC004F6368 then
      for J := 0 to Ld.F4 - 1 do
        if J mod F10 = 0 then begin
          Obj := dep_004F617C.dep_004FB588(dep_005091FC.V47.dep_004FB2F0(I).F60);
          Obj.F8 := dep_0040C758(dep_005091FC.V47.dep_004FB0C0);
          Obj.FC.W16(Ld.F8);
          for K := 0 to Ld.F8 - 1 do
            Obj.FC.dep_004A9C10(Ld.F1C^[J]^[K]);
          for L := 0 to dep_005091FC.V47.dep_004FB2F0(I).F40.FC - 1 do
            with dep_005091FC.V47.dep_004FB2F0(I).F40.dep_00509074(L) do Obj.dep_004F75BC(F1C, 0, 0);
        end;
  if not dep_008F6210 then Ld.Free;
end;
end.
