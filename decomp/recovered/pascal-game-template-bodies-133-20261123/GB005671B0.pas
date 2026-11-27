unit GB005671B0;
interface
type
TF = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  function dep_004FB258: Integer;
end;
TE = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TF;
end;
TU = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Single;
  Pad1: array[0..$60-$58-1] of Byte;
  F60: TE;
  Pad2: array[0..$84-$64-1] of Byte;
  F84: Byte;
end;
TL = class(TObject)
  function dep_00562434: Integer;
  function dep_0056233C(J: Integer): TU;
end;
TC = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..$18-$10-1] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TD = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
end;
TP = class(TObject)
  function dep_0056554C: Integer;
  function dep_005658F4(I: Integer): TL;
  procedure Outer;
end;
implementation
function TF.dep_004FB258: Integer; begin Result := 0; end;
function TL.dep_00562434: Integer; begin Result := 0; end;
function TL.dep_0056233C(J: Integer): TU; begin Result := nil; end;
function TP.dep_0056554C: Integer; begin Result := 0; end;
function TP.dep_005658F4(I: Integer): TL; begin Result := nil; end;
procedure TP.Outer;
var SA: Pointer absolute Self; U: TU; C: TC; D: TD;
  procedure sub_005671B0;
  var I, J, K: Integer;
  begin
    for I := dep_0056554C - 1 downto 0 do
      for J := dep_005658F4(I).dep_00562434 - 1 downto 0 do
      begin
        K := I;
        U := dep_005658F4(I).dep_0056233C(J);
        if (U.F60.F8.F20 = 2) and (U.F54 >= C.F18) and (U.F54 < C.F20) then
          if U.F60.F8.dep_004FB258 > D.F2C then
          begin
            C.F4 := C.F8;
            C.FC := -2;
          end
          else
            U.F84 := 1;
      end;
  end;
begin
  U := nil; C := nil; D := nil;
  sub_005671B0;
end;
end.
