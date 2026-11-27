unit GB006CBCF8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TV4Arr = array[0..0] of TV4;
PV4Arr = ^TV4Arr;
TD004AA0E0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..$17] of Byte;
  F24: PV4Arr;
  constructor dep_004AA0E0;
  procedure dep_004A95B4(N: Integer);
end;
TD004AA0E0C = class of TD004AA0E0;
TCnt = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
T10 = class(TObject)
  procedure dep_0055B8F4(O: TObject);
end;
TB = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: T10;
  Pad1: array[0..3] of Byte;
  F18: TCnt;
  Pad2: array[0..7] of Byte;
  F24: TD004AA0E0;
  F28: Integer;
end;
T1C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
T509 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: T1C;
end;
T40 = class(TObject)
  function dep_00509074(I: Integer): T509;
end;
TE = class(TObject)
  Pad0: array[0..$3B] of Byte;
  F40: T40;
end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TR = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PEArr;
  Pad1: array[0..$13] of Byte;
  F20: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$143] of Byte;
  F148: Boolean;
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
  function VBC: TR; virtual;
end;
TWd = class(TObject)
  Pad0: array[0..$9F] of Byte;
  FA4: TObject;
end;
TP = class(TObject)
  Pad0: array[0..$FD] of Byte;
  F102: Boolean;
end;
TV006CBCF8 = class(TObject)
  Pad0: array[0..$23] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad1: array[0..1] of Byte;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  Pad2: array[0..$18] of Byte;
  F65: Boolean;
  Pad3: array[0..1] of Byte;
  F68: TV4;
  procedure dep_004CCB5C(P: TP);
  function dep_004CC5C8: TWd;
  function dep_006C9644: Boolean;
  procedure dep_004CCB84(A: Single);
  procedure sub_006CBCF8(P: TP);
end;
var dep_004A8AAC: TD004AA0E0C;
function dep_00560AEC: TB;
function dep_007C76A8(W: TWd): TX;
function dep_0056A604(O: TObject): Single;
function dep_004A2B6C(A, B, X: Single): Single;
implementation
function dep_00560AEC: TB; begin Result := nil; end;
function dep_007C76A8(W: TWd): TX; begin Result := nil; end;
function dep_0056A604(O: TObject): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, X: Single): Single; begin Result := 0; end;
constructor TD004AA0E0.dep_004AA0E0; begin end;
procedure TD004AA0E0.dep_004A95B4(N: Integer); begin end;
procedure T10.dep_0055B8F4(O: TObject); begin end;
function T40.dep_00509074(I: Integer): T509; begin Result := nil; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
procedure TX.V27; begin end;
procedure TX.V28; begin end;
procedure TX.V29; begin end;
procedure TX.V30; begin end;
procedure TX.V31; begin end;
procedure TX.V32; begin end;
procedure TX.V33; begin end;
procedure TX.V34; begin end;
procedure TX.V35; begin end;
procedure TX.V36; begin end;
procedure TX.V37; begin end;
procedure TX.V38; begin end;
procedure TX.V39; begin end;
procedure TX.V40; begin end;
procedure TX.V41; begin end;
procedure TX.V42; begin end;
procedure TX.V43; begin end;
procedure TX.V44; begin end;
procedure TX.V45; begin end;
procedure TX.V46; begin end;
function TX.VBC: TR; begin Result := nil; end;
procedure TV006CBCF8.dep_004CCB5C(P: TP); begin end;
function TV006CBCF8.dep_004CC5C8: TWd; begin Result := nil; end;
function TV006CBCF8.dep_006C9644: Boolean; begin Result := False; end;
procedure TV006CBCF8.dep_004CCB84(A: Single); begin end;
{$R-}
procedure TV006CBCF8.sub_006CBCF8(P: TP);
var W: TWd; T, A: Single; N: Integer; V: TV4; B: TB; E: TE; R: TR; I, D, J: Integer;
begin
  dep_004CCB5C(P);
  if P.F102 then Exit;
  B := dep_00560AEC;
  if B = nil then Exit;
  B.F10.dep_0055B8F4(Self);
  if B.F24 = nil then B.F24 := dep_004A8AAC.dep_004AA0E0;
  W := dep_004CC5C8;
  R := dep_007C76A8(W).VBC;
  if R.F20 = 2 then
  begin
    E := R.F8[0];
    N := E.F40.dep_00509074(0).F1C.F8;
  end
  else
  begin
    E := R.F8[0];
    N := E.F40.dep_00509074(0).F1C.F8;
  end;
  if B.F24.F8 < B.F18.F8 then
  begin
    D := B.F24.F8;
    B.F24.dep_004A95B4(B.F18.F8);
    for I := D to B.F24.F8 - 1 do
      B.F24.F24[I] := F68;
  end;
  D := B.F28 - N;
  if dep_006C9644 then
  begin
    T := dep_0056A604(W.FA4);
    if F28 and (F30 > F2C) and (T >= F2C) and (T <= F30) then
      A := dep_004A2B6C(F34, F38, (T - F2C) / (F30 - F2C))
    else if F29 and (F40 > F3C) and (T >= F3C) and (T <= F40) then
      A := dep_004A2B6C(F44, F48, (T - F3C) / (F40 - F3C))
    else
      A := 1;
    if F65 then dep_004CCB84(A);
    if dep_007C76A8(W).F148 then
    begin
      for J := 0 to N - 1 do
      begin
        B.F24.F24[D].W := B.F24.F24[D].W * A;
        Inc(D);
      end;
    end
    else
    begin
      V := F68;
      V.W := A;
      for J := 0 to N - 1 do
      begin
        B.F24.F24[D] := V;
        Inc(D);
      end;
    end;
  end
  else if not dep_007C76A8(W).F148 then
  begin
    if F65 then dep_004CCB84(1);
    for J := 0 to N - 1 do
    begin
      B.F24.F24[D] := F68;
      Inc(D);
    end;
  end;
end;
end.
