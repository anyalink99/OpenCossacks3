unit GB00721BD8;
interface
type
TBytes = array[0..0] of Byte;
PBytes = ^TBytes;
TRows = array[0..0] of PBytes;
PRows = ^TRows;
TSng = array[0..0] of Single;
PSng = ^TSng;
TRowsS = array[0..0] of PSng;
PRowsS = ^TRowsS;
TPair = record X, Y: Integer; end;
TElem = record
  Pad0: array[0..$C-1] of Byte;
  FC: Single;
  A: array[0..255] of TPair;
end;
PElem = ^TElem;
TLs = class(TObject)
  function dep_00425DDC: Integer;
end;
TLs3 = class(TLs)
  function dep_0072FBD8(K: Integer): PElem;
end;
TItm = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  F14: Single;
  F18: TLs3;
end;
TLs2 = class(TLs)
  function dep_0072FE5C(T: Integer): TItm;
end;
TOb = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TLs2;
end;
TLs1 = class(TLs)
  function dep_007313E8: TOb;
end;
TC18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
end;
TB18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TC18;
end;
TA10 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TB18;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TA10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..$30-$28-1] of Byte;
  F30: Single;
  Pad3: array[0..$48-$34-1] of Byte;
  F48: TLs1;
  Pad4: array[0..$98-$4C-1] of Byte;
  F98: PRowsS;
  function dep_007281BC: Single;
  procedure sub_00721BD8(var Map: PRows; BS: Integer);
end;
function dep_004A6B30(V, A, B: Single): Boolean;
function dep_004A6D18(A, B: Integer): Integer;
implementation
function dep_004A6B30(V, A, B: Single): Boolean; begin Result := False; end;
function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function TLs.dep_00425DDC: Integer; begin Result := 0; end;
function TLs3.dep_0072FBD8(K: Integer): PElem; begin Result := nil; end;
function TLs2.dep_0072FE5C(T: Integer): TItm; begin Result := nil; end;
function TLs1.dep_007313E8: TOb; begin Result := nil; end;
function TX.dep_007281BC: Single; begin Result := 0; end;
procedure TX.sub_00721BD8(var Map: PRows; BS: Integer);
var
  I, K, BX, BY, T: Integer;
  Sum, Thr, Acc, Avg: Single;
  Layer: Byte;
  J: Integer;
begin
  if BS = 0 then Exit;
  Layer := F10.F5C.F18.F18;
  for BX := 0 to F20 div BS do
    for BY := 0 to F24 div BS do
      if F48.dep_00425DDC > 0 then
      begin
        Avg := 0;
        for I := 0 to BS - 1 do
          for J := 0 to BS - 1 do
            if dep_004A6B30(BX * BS + I, 0, F20) and dep_004A6B30(BY * BS + J, 0, F24) then
              Avg := Avg + F98^[BX * BS + I]^[BY * BS + J];
        Avg := Avg / Sqr(BS);
        with F48.dep_007313E8.F10 do
          for T := 0 to dep_00425DDC - 1 do
            if (dep_0072FE5C(T).F10 < Avg - Self.F30) and (dep_0072FE5C(T).F14 > Avg - Self.F30) then
            begin
              Sum := 0;
              for K := 0 to dep_0072FE5C(T).F18.dep_00425DDC - 1 do
                if dep_0072FE5C(T).F18.dep_0072FBD8(K).A[Layer].X > -1 then
                  Sum := dep_0072FE5C(T).F18.dep_0072FBD8(K).FC + Sum;
              Thr := Self.dep_007281BC * Sum;
              Acc := 0;
              K := 0;
              while (Acc < Thr) and (dep_0072FE5C(T).F18.dep_00425DDC > K) do
              begin
                if dep_0072FE5C(T).F18.dep_0072FBD8(K).A[Layer].X > -1 then
                  Acc := dep_0072FE5C(T).F18.dep_0072FBD8(K).FC + Acc;
                Inc(K);
              end;
              K := dep_004A6D18(0, K - 1);
              if dep_0072FE5C(T).F18.dep_0072FBD8(K).A[Layer].X >= 0 then
                for I := 0 to BS - 1 do
                  for J := 0 to BS - 1 do
                    if dep_004A6B30(BX * BS + I, 0, F20) and dep_004A6B30(BY * BS + J, 0, F24) then
                      Map^[BX * BS + I]^[BY * BS + J] := dep_0072FE5C(T).F18.dep_0072FBD8(K).A[Layer].X;
            end;
      end;
end;
end.
