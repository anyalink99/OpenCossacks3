unit GB00762590;
interface
{$G+}
uses GC00762590;
type
TCell = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8, FC, F10, F14, F18, F1C: Integer;
end;
TCellArr = array[0..1000000] of TCell;
PCellArr = ^TCellArr;
TPos = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: Single;
end;
TU = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TPos;
end;
TUArr = array[0..1000000] of TU;
PUArr = ^TUArr;
TList8 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: PUArr;
  FC: Integer;
end;
TObj = class(TObject)
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TU;
end;
TObjArr = array[0..1000000] of TObj;
PObjArr = ^TObjArr;
TList8O = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: PObjArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PCellArr;
  Pad0: array[0..$40-$14-1] of Byte;
  F40: TList8O;
  F44: TList8;
  Pad1: array[0..$50-$48-1] of Byte;
  F50, F54, F58, F5C: Integer;
  function dep_00762024(U: TU): Integer;
  procedure dep_007623F0(X, Y: Integer);
  procedure sub_00762590(Budget: Integer);
end;
function dep_004A6AA0(S: Single): Integer;
implementation
function TObj.dep_0078EDEC: Integer; begin Result := 0; end;
function TObj.dep_0078E3E8(I: Integer): TU; begin Result := nil; end;
function TX.dep_00762024(U: TU): Integer; begin Result := 0; end;
procedure TX.dep_007623F0(X, Y: Integer); begin end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00762590(Budget: Integer);
var B: Boolean; Obj: TObj; SX, SY: Single; HX, HY, Cnt, V, I, J: Integer;
  C: TCell; C2: TCell; X, Y: Integer; U: TU; K: Integer;
begin
  if (F58 = 0) and (F5C = 0) then begin
    K := 0;
    B := F10^[K].F10 > 0;
    for I := 0 to F4 - 1 do begin
      C := F10^[I];
      K := K; K := K; K := K; K := K; K := K; K := K; 

      if C.F10 <> C.F18 then begin
        C.F18 := C.F10;
        C.F8 := F50;
        C.FC := F54;
      end;
      if C.F10 <> 0 then begin
        C.F10 := 0;
        C.F14 := 0;
      end;
      if ((C.F18 > 0) <> B) or (I div F8 > K div F8) then begin
        F10^[K].F1C := I - 1;
        K := I;
        B := F10^[K].F18 > 0;
      end;
    end;
    F10^[K].F1C := F4 - 1;
  end;
  Cnt := 0;
  HX := dep_008FA508.dep_00710208 div 2;
  HY := dep_008FA508.dep_00710210 div 2;
  SX := dep_008FA508.dep_00710208 / F8;
  SY := dep_008FA508.dep_00710210 / FC;
  for I := F58 to F40.FC - 1 do begin
    Obj := F40.F8^[I];
    for J := F5C to Obj.dep_0078EDEC - 1 do begin
      Inc(Cnt);
      if Cnt > Budget then begin
        F5C := J;
        F58 := I;
        Exit;
      end;
      U := Obj.dep_0078E3E8(J);
      X := dep_004A6AA0((HX + U.F44.F1C) / SX);
      Y := dep_004A6AA0((HY + U.F44.F24) / SY);
      if (X >= 0) and (X < F8) and (Y >= 0) and (Y < FC) then begin
        V := dep_00762024(U);
        K := F8 * Y + X;
        C2 := F10^[K];
        if C2.F10 < V then begin
          C2.F10 := V;
          C2.F14 := K;
          dep_007623F0(X, Y);
        end;
      end;
    end;
    F5C := 0;
  end;
  for I := F5C to F44.FC - 1 do begin
    Inc(Cnt);
    if Cnt > Budget then begin
      F5C := I;
      F58 := F40.FC;
      Exit;
    end;
    U := F44.F8^[I];
    X := dep_004A6AA0((HX + U.F44.F1C) / SX);
    Y := dep_004A6AA0((HY + U.F44.F24) / SY);
    if (X >= 0) and (X < F8) and (Y >= 0) and (Y < FC) then begin
      V := dep_00762024(U);
      K := F8 * Y + X;
      C2 := F10^[K];
      if C2.F10 < V then begin
        C2.F10 := V;
        C2.F14 := K;
        dep_007623F0(X, Y);
      end;
    end;
  end;
  F58 := 0;
  F5C := 0;
end;
end.
