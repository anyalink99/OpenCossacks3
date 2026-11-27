unit GB00726488;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuat = record X, Y, Z, W: Single; end;
TD004A9B84 = class(TObject)
  F4, F8: Integer;
  function dep_004A9D98(I: Integer): TVec3;
end;
TObj74 = class(TObject)
  F4: array[0..10] of Integer;
  F30: Byte;
  F34: array[0..7] of Integer;
  F54: TVec3;
end;
TItem58 = class(TObject)
  F4, F8, FC: Integer;
  F10, F14: Single;
  F18, F1C: Integer;
  F20: TObj74;
  F24: Integer;
end;
TL58 = class(TObject)
  F4, F8, FC: Integer;
  function dep_005DFBF8(I: Integer): TItem58;
end;
TF5C5C = class(TObject)
  F4: array[0..6] of Integer;
  F20, F24: Integer;
  F28: TVec3;
end;
TFB4 = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
end;
TFB8 = class(TObject)
  F4: AnsiString;
end;
TF5C = class(TObject)
  F4: array[0..10] of Integer;
  F30: Single;
  F34: array[0..8] of Integer;
  F58: TL58;
  F5C: TF5C5C;
  F60: array[0..14] of Integer;
  F9C: AnsiString;
  FA0: array[0..4] of Integer;
  FB4: TFB4;
  FB8: TFB8;
  procedure dep_0072C0C4;
  function dep_0072C250(A, B: TItem58): Boolean;
end;
TStr = class(TObject)
  function dep_00425DDC: Integer;
end;
TF34 = class(TObject)
  F4: array[0..5] of Integer;
  F1C: TStr;
  function dep_0074A008(I: Integer): TObj74;
  function dep_0074A214: TObj74;
end;
TNamed = class(TObject)
  F4, F8, FC, F10: Integer;
  F14: AnsiString;
end;
TL30 = class(TObject)
  function dep_004CA3B8: TQuat;
  procedure dep_004CA3D4(const Q: TQuat);
end;
TG = class(TObject)
  F4: Integer;
  F8, F14: TVec3;
  F20: array[0..4] of Integer;
  F34: TF34;
  F38, F3C, F40, F44: Integer;
  F48: TObj74;
  F4C: Integer;
  function dep_007452D0(const S: AnsiString): TNamed;
  procedure dep_007464A4(A, B: Integer; X, Y: Single);
  procedure dep_007464E0(A, B: TObj74; C: Integer);
  procedure dep_007468C4(A: TObj74; B: Integer);
  function dep_00745584(A: TObj74): TL30;
  procedure dep_00746994(A: TObj74);
end;
TF10 = class(TObject)
  F4: array[0..88] of Integer;
  F168: TG;
end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: TF10;
  F14: array[0..16] of Integer;
  F58: TD004A9B84;
  F5C: TF5C;
  procedure dep_0072489C(X, Y: Single);
  procedure dep_00725F28;
  procedure dep_00725C60;
  procedure dep_00726218;
  procedure dep_00726310;
  procedure dep_00724FEC;
  procedure dep_00726108;
  procedure dep_007261B0;
  procedure dep_007254AC;
  procedure dep_00725A68;
  procedure sub_00726488;
end;
function dep_008CE498(const S: AnsiString): AnsiString;
function dep_00439FEC(const X: Extended): Integer;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A215C(const Q: TQuat): TVec3;
procedure dep_004A359C(var V: TVec3);
function dep_004A29D0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_004A21C8(const V: TVec3; W: Single): TQuat;
implementation
function TD004A9B84.dep_004A9D98(I: Integer): TVec3; begin end;
function TL58.dep_005DFBF8(I: Integer): TItem58; begin Result := nil; end;
procedure TF5C.dep_0072C0C4; begin end;
function TF5C.dep_0072C250(A, B: TItem58): Boolean; begin Result := False; end;
function TStr.dep_00425DDC: Integer; begin Result := 0; end;
function TF34.dep_0074A008(I: Integer): TObj74; begin Result := nil; end;
function TF34.dep_0074A214: TObj74; begin Result := nil; end;
function TL30.dep_004CA3B8: TQuat; begin end;
procedure TL30.dep_004CA3D4(const Q: TQuat); begin end;
function TG.dep_007452D0(const S: AnsiString): TNamed; begin Result := nil; end;
procedure TG.dep_007464A4(A, B: Integer; X, Y: Single); begin end;
procedure TG.dep_007464E0(A, B: TObj74; C: Integer); begin end;
procedure TG.dep_007468C4(A: TObj74; B: Integer); begin end;
function TG.dep_00745584(A: TObj74): TL30; begin Result := nil; end;
procedure TG.dep_00746994(A: TObj74); begin end;
procedure TX.dep_0072489C(X, Y: Single); begin end;
procedure TX.dep_00725F28; begin end;
procedure TX.dep_00725C60; begin end;
procedure TX.dep_00726218; begin end;
procedure TX.dep_00726310; begin end;
procedure TX.dep_00724FEC; begin end;
procedure TX.dep_00726108; begin end;
procedure TX.dep_007261B0; begin end;
procedure TX.dep_007254AC; begin end;
procedure TX.dep_00725A68; begin end;
function dep_008CE498(const S: AnsiString): AnsiString; begin end;
function dep_00439FEC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A215C(const Q: TQuat): TVec3; begin end;
procedure dep_004A359C(var V: TVec3); begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_004A21C8(const V: TVec3; W: Single): TQuat; begin end;
procedure TX.sub_00726488;
var
  I: Integer;
  L4: TItem58;
  L8, LC: TObj74;
  L10, L14: Integer;
  L18: AnsiString;
  K: Integer;
  L20, L24: Single;
  W, H: Integer;
  L30: TL30;
  L31: Boolean;
  O: TG;
  V48: TVec3;
begin
  if F58.F8 <> 0 then
  begin
    if F5C.FB4 = nil then
    begin
      dep_008CE498('Unknown castle type');
      Exit;
    end;
    if F5C.FB8 = nil then
    begin
      dep_008CE498('Unknown castle scheme');
      Exit;
    end;
    W := dep_00439FEC(F58.dep_004A9D98(0).X);
    H := dep_00439FEC(F58.dep_004A9D98(0).Z);
    dep_008CE498('castle type: ' + F5C.FB4.FC);
    dep_008CE498('castle scheme: ' + F5C.FB8.F4);
    dep_008CE498('Recognizing castle scheme');
    F5C.dep_0072C0C4;
    O := F10.F168;
    L18 := F5C.F9C;
    O := TG(O.dep_007452D0(L18));
    TNamed(O).F14 := 'castle';
    O := F10.F168;
    for I := 0 to F5C.F58.FC - 1 do
    begin
      L8 := F5C.F58.dep_005DFBF8(I).F20;
      L10 := F5C.F58.dep_005DFBF8(I).F24;
      O.F48 := L8;
      O.F8 := dep_004A2144(3.4e38, 3.4e38, 3.4e38);
      O.F14 := dep_004A2144(3.4e38, 3.4e38, 3.4e38);
      L20 := F5C.F58.dep_005DFBF8(I).F10 * F5C.F30;
      L24 := F5C.F58.dep_005DFBF8(I).F14 * F5C.F30;
      O.dep_007464A4(L10, 0, W + L20, H + L24);
      F5C.F58.dep_005DFBF8(I).F20 := O.F34.dep_0074A008(O.F34.F1C.dep_00425DDC - 1);
      dep_0072489C(W + L20, H + L24);
    end;
    dep_008CE498('Modify tower positions');
    dep_00725F28;
    dep_00725C60;
    dep_00726218;
    dep_00726310;
    dep_00724FEC;
    dep_00726108;
    dep_00725F28;
    dep_007261B0;
    dep_008CE498('Adding walls');
    for I := 0 to F5C.F58.FC - 1 do
      for K := I + 1 to F5C.F58.FC - 1 do
      begin
        Self := Self;
        O := TG(F5C.F58.dep_005DFBF8(I));
        L4 := F5C.F58.dep_005DFBF8(K);
        if F5C.dep_0072C250(TItem58(O), L4) then
        begin
          O := F10.F168;
          L8 := O.F34.dep_0074A008(I);
          LC := O.F34.dep_0074A008(K);
          O.F14 := L8.F54;
          O.F4C := F5C.F5C.F20;
          L14 := F5C.F5C.F24;
          O.dep_007464E0(L8, LC, O.F4C);
          O.dep_007468C4(O.F34.dep_0074A214, L14);
          L30 := O.dep_00745584(O.F34.dep_0074A214);
          V48 := dep_004A215C(L30.dep_004CA3B8);
          dep_004A359C(V48);
          L31 := False;
          if dep_004A29D0(V48, F5C.F5C.F28) < 0 then
          begin
            O.dep_00746994(O.F34.dep_0074A214);
            L31 := True;
          end;
      if L8.F30 = 2 then
      begin
        L30 := TG(O).dep_00745584(L8);
        V48 := dep_004A2504(L8.F54, LC.F54);
        V48.Y := 0;
        dep_004A328C(V48);
        dep_004A3B9C(V48, Pi / 2);
        if L31 then
          dep_004A3B9C(V48, Pi);
        L30.dep_004CA3D4(dep_004A21C8(V48, 0));
      end;
      if LC.F30 = 2 then
      begin
        L30 := TG(O).dep_00745584(LC);
        V48 := dep_004A2504(LC.F54, L8.F54);
        dep_004A328C(V48);
        dep_004A3B9C(V48, Pi / 2);
        if L31 then
          dep_004A3B9C(V48, Pi);
        L30.dep_004CA3D4(dep_004A21C8(V48, 0));
      end;
        end;
      end;
    dep_007254AC;
    dep_00725A68;
  end;
end;
end.
