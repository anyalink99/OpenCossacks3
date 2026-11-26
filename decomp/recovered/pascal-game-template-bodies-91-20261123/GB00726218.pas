unit GB00726218;
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TVec3;
end;
TL74 = class(TObject)
  function dep_0074A008(I: Integer): TI;
end;
TC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL74;
end;
TF10 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: TC;
end;
TL5D = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_005DFBF8(I: Integer): Pointer;
end;
TF5C = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Pointer;
  Pad1: array[0..$58-$38-1] of Byte;
  F58: TL5D;
  function dep_0072C250(A, B: Pointer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF10;
  Pad1: array[0..$5C-$14-1] of Byte;
  F5C: TF5C;
  procedure dep_007249AC(P: Pointer; X1, Z1, X2, Z2: Single);
  procedure sub_00726218;
end;
implementation
function TL74.dep_0074A008(I: Integer): TI; begin Result := nil; end;
function TL5D.dep_005DFBF8(I: Integer): Pointer; begin Result := nil; end;
function TF5C.dep_0072C250(A, B: Pointer): Boolean; begin Result := False; end;
procedure TX.dep_007249AC(P: Pointer; X1, Z1, X2, Z2: Single); begin end;
procedure TX.sub_00726218;
var
  A, B: Pointer;
  V1, V2: TVec3;
  I, J: Integer;
begin
  for I := 0 to F5C.F58.FC - 1 do
    for J := I + 1 to F5C.F58.FC - 1 do begin
      A := F5C.F58.dep_005DFBF8(I);
      B := F5C.F58.dep_005DFBF8(J);
      if F5C.dep_0072C250(A, B) then begin
        with F10.F168 do begin
          V1 := F34.dep_0074A008(I).F54;
          V2 := F34.dep_0074A008(J).F54;
        end;
        dep_007249AC(F5C.F34, V1.X, V1.Z, V2.X, V2.Z);
      end;
    end;
end;
end.
