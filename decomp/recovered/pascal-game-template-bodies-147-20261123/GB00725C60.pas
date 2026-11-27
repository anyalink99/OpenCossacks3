unit GB00725C60;
interface
type
TVec3 = record X, Y, Z: Single; end;
TF20 = class(TObject)
  Pad0: array[4..$57] of Byte;
  F58: Single;
end;
TItem = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[$18..$1F] of Byte;
  F20: TF20;
  Pad2: array[$24..$33] of Byte;
  F34: Boolean;
end;
TList58 = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  function dep_005DFBF8(I: Integer): TItem;
end;
TB8 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Integer;
  F14: Single;
end;
TOw = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: Single;
  Pad1: array[$34..$57] of Byte;
  F58: TList58;
  Pad2: array[$5C..$5F] of Byte;
  F60: Pointer;
  Pad3: array[$64..$B7] of Byte;
  FB8: TB8;
  procedure dep_0072D200;
end;
TF4 = class(TObject)
  Pad0: array[4..$4F] of Byte;
  F50: Single;
end;
TS58 = class(TObject)
  function dep_004A9D98(I: Integer): TVec3;
end;
TC8 = class(TObject)
  function dep_0082EDCC(I, J: Integer): Single;
  procedure dep_0082EE04(I, J: Integer; V: Single);
end;
TG = class(TObject)
  Pad0: array[4..$C7] of Byte;
  FC8: TC8;
  Pad1: array[$CC..$D3] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[8..$57] of Byte;
  F58: TS58;
  F5C: TOw;
  function dep_0071D89C: TG;
  function dep_00724E48(P: Pointer; I, J: Integer): Integer;
  procedure sub_00725C60;
end;
function dep_0043A02C(const Base, Exponent: Extended): Extended;
implementation
function TList58.dep_005DFBF8(I: Integer): TItem; begin Result := nil; end;
procedure TOw.dep_0072D200; begin end;
function TS58.dep_004A9D98(I: Integer): TVec3; begin end;
function TC8.dep_0082EDCC(I, J: Integer): Single; begin Result := 0; end;
procedure TC8.dep_0082EE04(I, J: Integer; V: Single); begin end;
function TX.dep_0071D89C: TG; begin Result := nil; end;
function TX.dep_00724E48(P: Pointer; I, J: Integer): Integer; begin Result := 0; end;
function dep_0043A02C(const Base, Exponent: Extended): Extended; begin Result := 0; end;
procedure TX.sub_00725C60;
var
  PX, PY, Sum, WSum, Dist, Alpha, Base, Cur: Single;
  I, J, W, H: Integer;
  O: TOw;
  K: Integer;
begin
  O := F5C;
  O.dep_0072D200;
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  Base := O.FB8.F14;
  for I := -W div 2 to W div 2 do
    for J := -H div 2 to H div 2 do
    begin
      Alpha := (255 - (dep_00724E48(O.F60, I, J) mod $10000) div $100) / (255 - O.FB8.F10);
      WSum := 0;
      Sum := 0;
      for K := 0 to O.F58.FC - 1 do
        if O.F58.dep_005DFBF8(K).F34 then
        begin
          PX := F58.dep_004A9D98(0).X + O.F58.dep_005DFBF8(K).F10 * O.F30;
          PY := F58.dep_004A9D98(0).Z + O.F58.dep_005DFBF8(K).F14 * O.F30;
          Dist := Sqrt(Sqr(PX - I) + Sqr(PY - J));
          WSum := WSum + dep_0043A02C(1 / Dist, F4.F50);
          Sum := Sum + O.F58.dep_005DFBF8(K).F20.F58 * dep_0043A02C(1 / Dist, F4.F50);
        end;
      if WSum > 0 then
        Sum := Sum / WSum;
      Cur := dep_0071D89C.FC8.dep_0082EDCC(W div 2 + I, H div 2 - J);
      dep_0071D89C.FC8.dep_0082EE04(W div 2 + I, H div 2 - J, (Sum + Base) * Alpha + (1 - Alpha) * Cur);
    end;
end;
end.
