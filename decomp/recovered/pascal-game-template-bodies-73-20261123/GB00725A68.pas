unit GB00725A68;
interface
type
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$54-$10-1] of Byte;
  F54: Single;
  Pad2: array[0..3] of Byte;
  F5C: Single;
end;
TCnt = class(TObject)
  function dep_00425DDC: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TCnt;
  function dep_0074A008(I: Integer): TItem;
end;
TO1 = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Integer;
end;
TF10 = class(TObject)
  function dep_00729A74(const S: AnsiString): TO1;
end;
TF20 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF10;
end;
TFB4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TF20;
end;
TF5C = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TFB4;
end;
TF168 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
end;
TF10x = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TF168;
end;
TE8 = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TOw = class(TObject)
  Pad0: array[0..$D4-5] of Byte;
  FD4, FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
end;
TGrid = array of array of Byte;
TV = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF10x;
  Pad1: array[0..$2C-$14-1] of Byte;
  F2C: Boolean;
  Pad2: array[0..$5C-$2D-1] of Byte;
  F5C: TF5C;
  Pad3: array[0..$B4-$60-1] of Byte;
  FB4, FB8: TGrid;
  function dep_0071D89C: TOw;
  procedure sub_00725A68;
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6A5C(X: Single): Integer;
implementation
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function TCnt.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0074A008(I: Integer): TItem; begin Result := nil; end;
function TF10.dep_00729A74(const S: AnsiString): TO1; begin Result := nil; end;
function TV.dep_0071D89C: TOw; begin Result := nil; end;
procedure TV.sub_00725A68;
var I, R, CX, CY, W, H, Off: Integer; S: AnsiString; L: TL; Obj: TO1; X, Y: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  if F2C then Off := dep_00439FEC(dep_0071D89C.FE8.F118) else Off := 0;
  L := F10.F168.F34;
  for I := 0 to L.F1C.dep_00425DDC - 1 do begin
    S := L.dep_0074A008(I).FC;
    Obj := F5C.FB4.F20.F10.dep_00729A74(S);
    CX := dep_004A6A5C(L.dep_0074A008(I).F54);
    CY := dep_004A6A5C(L.dep_0074A008(I).F5C);
    R := Obj.F40;
    for X := CX - R to CX + R do
      for Y := CY - R to CY + R do
        if Sqr(X - CX) + Sqr(Y - CY) <= Sqr(R) then begin
          FB8[Off + X + W div 2][Off + Y + H div 2] := 1;
          FB4[Off + X + W div 2][Off + Y + H div 2] := 1;
        end;
  end;
end;
end.
