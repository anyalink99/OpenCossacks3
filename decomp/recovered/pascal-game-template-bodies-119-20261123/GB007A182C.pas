unit GB007A182C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TSz = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
  Pad1: array[$14..$17] of Byte;
  F18: Integer;
end;
TItem = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: TSz;
  Pad1: array[$18..$87] of Byte;
  F88, F8C: Single;
  Pad2: array[$90..$E7] of Byte;
  FE8: TVec3;
  FF4: Single;
  FF8: TVec3;
  Pad3: array[$104..$107] of Byte;
  F108: Integer;
end;
TL = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Byte;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
  procedure dep_0079B0A0(const V: TVec3);
end;
TX = class(TObject)
  Pad0: array[4..$27] of Byte;
  F28: TVec3;
  F34: TL;
  Pad1: array[$38..$3B] of Byte;
  F3C: Single;
  Pad2: array[$40..$53] of Byte;
  F54: Integer;
  Pad3: array[$58..$77] of Byte;
  F78, F7C: Single;
  Pad4: array[$80..$9B] of Byte;
  F9C: TVec3;
  FA8: TVec3;
  function dep_00792458(const V: TVec3): Single;
  procedure dep_007A11B8(var A, B, C: TVec3; N1, N2: Integer; F: Single; var G: Single);
  procedure sub_007A182C;
end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A359C(var V: TVec3);
implementation
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_0079B0A0(const V: TVec3); begin end;
function TX.dep_00792458(const V: TVec3): Single; begin Result := 0; end;
procedure TX.dep_007A11B8(var A, B, C: TVec3; N1, N2: Integer; F: Single; var G: Single); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A359C(var V: TVec3); begin end;
procedure TX.sub_007A182C;
var
  Idx, Cnt: Integer;
  W, Ang, S10, H: Single;
  V18, V24, V30, V3C, P48: TVec3;
  I, N: Integer;
begin
  V3C := dep_004A3C30(FA8, -Pi / 2);
  Ang := dep_00792458(FA8);
  F34.dep_0079B0A0(F9C);
  for I := F34.dep_0079AF6C - 1 downto 0 do
    F34.dep_0079AF38(I).F108 := 0;
  N := F34.dep_0079AF6C;
  P48 := F28;
  while N > 0 do
  begin
    Cnt := 0;
    Idx := -1;
    for I := 0 to F34.dep_0079AF6C - 1 do
      if F34.dep_0079AF38(I).F108 = 0 then
      begin
        Inc(Cnt);
        if (N + 1) div 2 = Cnt then
        begin
          Idx := I;
          Break;
        end;
      end;
    if Idx < 0 then Break;
    with F34.dep_0079AF38(Idx) do
    begin
      FE8 := P48;
      FF4 := Ang;
      FF8 := V3C;
      F108 := 1;
    end;
    if N > 1 then
    begin
      with F34.dep_0079AF38(Idx) do
      begin
        W := F14.F10 * F88;
        H := F14.F18 * F8C;
      end;
      V18 := dep_004A2338(P48, dep_004A368C(V3C, W / 2 + F78));
      V24 := dep_004A2338(P48, dep_004A368C(V3C, -W / 2 - F78));
      S10 := F3C / 2 - W / 2 - F78;
      V30 := V3C;
      if Idx > 0 then
        dep_007A11B8(V18, V30, V3C, Idx - 1, 0, S10, H);
      dep_004A359C(V30);
      if F34.dep_0079AF6C - 1 > Idx then
        dep_007A11B8(V24, V30, V3C, Idx + 1, F34.dep_0079AF6C - 1, S10, H);
      P48 := dep_004A2504(P48, dep_004A368C(FA8, H + F7C));
    end;
    N := 0;
    for I := F34.dep_0079AF6C - 1 downto 0 do
      if F34.dep_0079AF38(I).F108 = 0 then Inc(N);
  end;
  for I := F34.dep_0079AF6C - 1 downto 0 do
    with F34.dep_0079AF38(I) do
      if F108 = 0 then
      begin
        FE8 := Self.F28;
        FF4 := Ang;
        FF8 := V3C;
      end;
  F34.F8 := 1;
  F54 := 1;
end;
end.
