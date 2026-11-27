unit GB0074B468;
interface
type
TCell = class;
TV = class(TObject)
  Pad0: array[0..$15C-5] of Byte;
  F15C: TCell;
end;
TU = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TV;
end;
TCell = class(TObject)
  F4: TU;
end;
TGrid = class(TObject)
  function dep_0074B05C: Integer;
  function dep_0074B068: Integer;
  function dep_0074B088(X, Y: Integer): TCell;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: array of array of TCell;
  procedure sub_0074B468(A, B: TGrid);
end;
implementation
function TGrid.dep_0074B05C: Integer; begin Result := 0; end;
function TGrid.dep_0074B068: Integer; begin Result := 0; end;
function TGrid.dep_0074B088(X, Y: Integer): TCell; begin Result := nil; end;
procedure TX.sub_0074B468(A, B: TGrid);
var
  I, J: Integer;
  C: TCell;
  L: Integer;
  C2: TCell;
begin
  if A <> nil then
    for I := A.dep_0074B05C - 1 downto 0 do
      for J := A.dep_0074B068 - 1 downto 0 do begin
        if (I < Length(FC)) and (J < Length(FC[I])) then C := FC[I][J] else C := nil;
        if (C <> nil) and (C.F4 <> nil) and (C.F4.FCC <> nil) then
          with C.F4.FCC do begin
            F15C := A.dep_0074B088(I, J);
            if A.dep_0074B088(I, J) <> nil then A.dep_0074B088(I, J).F4 := C.F4;
          end;
      end;
  if B <> nil then
    for I := 1 to B.dep_0074B05C do
      for J := 1 to B.dep_0074B068 do begin
        L := Length(FC);
        if (L - I >= 0) and (L - I < L) and (Length(FC[L - I]) - J >= 0) and (Length(FC[L - I]) - J < Length(FC[L - I])) then
          C2 := FC[L - I][Length(FC[L - I]) - J]
        else C2 := nil;
        if (C2 <> nil) and (C2.F4 <> nil) and (C2.F4.FCC <> nil) then
          with C2.F4.FCC do begin
            F15C := B.dep_0074B088(B.dep_0074B05C - I, B.dep_0074B068 - J);
            if B.dep_0074B088(B.dep_0074B05C - I, B.dep_0074B068 - J) <> nil then B.dep_0074B088(B.dep_0074B05C - I, B.dep_0074B068 - J).F4 := C2.F4;
          end;
      end;
end;
end.
