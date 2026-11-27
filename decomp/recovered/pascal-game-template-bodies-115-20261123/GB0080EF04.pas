unit GB0080EF04;
{$G+}
interface
uses GC0080EF04;
type
TPRec = packed record
  F0, F2, F4: SmallInt;
  F6, F7: Byte;
  F8: ShortInt;
  F9, FA: Byte;
  Pad: Byte;
  FC, F10: Integer;
end;
TQRec = record
  X, Y: Integer;
  B8, B9: Byte;
  WA: SmallInt;
  BC: Byte;
  I10, I14: Integer;
  B18, B19: Byte;
  W1A, W1C: SmallInt;
end;
TRow = array[0..1] of Byte;
PRow = ^TRow;
TBuf = array[0..7] of TRow;
TMap = class(TObject)
  procedure dep_00832264(var R: TQRec; var B: Byte);
  procedure dep_00831AC8(var R: TQRec; var B: Byte);
  procedure dep_00831C08(var R: TQRec; var B: Byte);
  procedure dep_00831E10(var R: TQRec; var B: Byte);
  procedure dep_008310CC(X, Y: Integer; C: Byte; var B: Byte);
  function dep_0082EB4C(X, Y: Integer): Boolean;
  procedure dep_0082ED00(X, Y: Integer; var B: TBuf);
end;
TObjV = class(TObject)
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
end;
TObjE = class(TObject)
  procedure dep_0077984C(var P: TPRec; F: Boolean; A, B: Single);
end;
TV = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TMap;
  FCC: TObjV;
  Pad1: array[0..$D4-$D0-1] of Byte;
  FD4, FD8: Integer;
  Pad2: array[0..$E8-$DC-1] of Byte;
  FE8: TObjE;
  procedure dep_0080EC30(X, Y: Integer);
  procedure dep_0080D0E0(X, Y: Integer);
  procedure M(var P: TPRec; F: Boolean; A, B: Single);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6AA0(S: Single): Integer;
implementation
procedure TMap.dep_00832264(var R: TQRec; var B: Byte); begin end;
procedure TMap.dep_00831AC8(var R: TQRec; var B: Byte); begin end;
procedure TMap.dep_00831C08(var R: TQRec; var B: Byte); begin end;
procedure TMap.dep_00831E10(var R: TQRec; var B: Byte); begin end;
procedure TMap.dep_008310CC(X, Y: Integer; C: Byte; var B: Byte); begin end;
function TMap.dep_0082EB4C(X, Y: Integer): Boolean; begin Result := False; end;
procedure TMap.dep_0082ED00(X, Y: Integer; var B: TBuf); begin end;
procedure TObjV.V0; begin end;
procedure TObjV.V1; begin end;
procedure TObjV.V2; begin end;
procedure TObjV.V3; begin end;
procedure TObjV.V4; begin end;
procedure TObjV.V5; begin end;
procedure TObjV.V6; begin end;
procedure TObjV.V7; begin end;
procedure TObjV.V8; begin end;
procedure TObjV.V9; begin end;
procedure TObjV.V10; begin end;
procedure TObjV.V11; begin end;
procedure TObjV.V12; begin end;
procedure TObjV.V13; begin end;
procedure TObjV.V14; begin end;
procedure TObjV.V15; begin end;
procedure TObjV.V16; begin end;
procedure TObjV.V17; begin end;
procedure TObjV.V18; begin end;
procedure TObjV.V19; begin end;
procedure TObjV.V20; begin end;
procedure TObjV.V21; begin end;
procedure TObjV.V22; begin end;
procedure TObjV.V23; begin end;
procedure TObjV.V24; begin end;
procedure TObjV.V25; begin end;
procedure TObjV.V26; begin end;
procedure TObjV.V27; begin end;
procedure TObjV.V28; begin end;
procedure TObjV.V29; begin end;
procedure TObjV.V30; begin end;
procedure TObjV.V31; begin end;
procedure TObjV.V32; begin end;
procedure TObjV.V33; begin end;
procedure TObjV.V34; begin end;
procedure TObjV.V35; begin end;
procedure TObjV.V36; begin end;
procedure TObjV.V37; begin end;
procedure TObjV.V38; begin end;
procedure TObjV.V39; begin end;
procedure TObjV.V40; begin end;
procedure TObjE.dep_0077984C(var P: TPRec; F: Boolean; A, B: Single); begin end;
procedure TV.dep_0080EC30(X, Y: Integer); begin end;
procedure TV.dep_0080D0E0(X, Y: Integer); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure TV.M(var P: TPRec; F: Boolean; A, B: Single);
var K, I: Integer; Bt: Byte; X, Y, X2, Y2, R2, J: Integer; Rec: TQRec; Buf: TBuf; PB: PRow;
begin
  FE8.dep_0077984C(P, F, A, B);
  X := dep_004A6A5C(A) + FD4 div 2;
  Y := dep_004A6A5C(-B) + FD8 div 2;
  X2 := dep_004A6AA0(2 * A + FD4);
  Y2 := dep_004A6AA0(-B * 2 + FD8);
  if F then
  begin
    if P.F6 <> 0 then
    begin
      Rec.B18 := 3; Rec.X := X2; Rec.Y := Y2; Rec.B19 := 1; Rec.WA := P.F2; Rec.B8 := 1; Rec.B9 := P.FA;
      Rec.I10 := P.FC; Rec.I14 := P.F10;
      FC8.dep_00832264(Rec, Bt);
      K := 5;
    for I := (X - K) * 2 to (X + K) * 2 do
      for J := (Y - K) * 2 to (Y + K) * 2 do
        dep_0080EC30(I, J);
    for I := X - K to X + K do
      for J := Y - K to Y + K do
        dep_0080D0E0(I, J);
    FCC.V40;

    end;
    if (P.F0 > -1) and (P.F6 = 0) then
    begin
      Rec.B18 := 0; Rec.X := X2; Rec.Y := Y2; Rec.W1A := P.F0; Rec.B8 := P.F9; Rec.B9 := P.FA;
      Rec.I10 := P.FC; Rec.I14 := P.F10;
      FC8.dep_00831AC8(Rec, Bt);
      FCC.V40;
    end;
    if (P.F2 > -1) and (P.F4 < 0) and (P.F6 = 0) then
    begin
      Rec.B18 := 1; Rec.X := X2; Rec.Y := Y2; Rec.WA := P.F2; Rec.BC := P.F7; Rec.W1A := P.F8; Rec.B8 := P.F9;
      Rec.B9 := P.FA; Rec.I10 := P.FC; Rec.I14 := P.F10;
      FC8.dep_00831C08(Rec, Bt);
      R2 := Rec.B8 + 10;
    for I := X * 2 - R2 * 2 to X * 2 + R2 * 2 do
      for J := Y * 2 - R2 * 2 to Y * 2 + R2 * 2 do
        FC8.dep_008310CC(I, J, P.F2, Bt);
    for I := (X - R2) * 2 to (X + R2) * 2 do
      for J := (Y - R2) * 2 to (Y + R2) * 2 do
        dep_0080EC30(I, J);
    for I := X - R2 to X + R2 do
      for J := Y - R2 to Y + R2 do
        dep_0080D0E0(I, J);
    FCC.V40;

    end;
    if (P.F2 > -1) and (P.F4 > -1) and (P.F6 = 0) then
    begin
      Rec.B18 := 2; Rec.X := X2; Rec.Y := Y2; Rec.WA := P.F2; Rec.BC := P.F7; Rec.W1A := P.F4; Rec.W1C := P.F8;
      Rec.B8 := P.F9; Rec.B9 := P.FA; Rec.I10 := P.FC; Rec.I14 := P.F10;
      FC8.dep_00831E10(Rec, Bt);
      R2 := Rec.B8 + 10 + 4;
    for I := X * 2 - R2 * 2 to X * 2 + R2 * 2 do
      for J := Y * 2 - R2 * 2 to Y * 2 + R2 * 2 do
        FC8.dep_008310CC(I, J, P.F2, Bt);
    for I := (X - R2) * 2 to (X + R2) * 2 do
      for J := (Y - R2) * 2 to (Y + R2) * 2 do
        dep_0080EC30(I, J);
    for I := X - R2 to X + R2 do
      for J := Y - R2 to Y + R2 do
        dep_0080D0E0(I, J);
    FCC.V40;

    end;
  end
  else if FC8.dep_0082EB4C(X2, Y2) then
  begin
    FC8.dep_0082ED00(X2 shr 1, Y2 shr 1, Buf);
    PB := @Buf[X2 and 1];
    P.F8 := PB^[Y2 and 1] + dep_008FA718[P.F7];
  end;
end;
end.
