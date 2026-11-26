unit GB0078CE5C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TItem = class(TObject)
  Pad0: array[0..$84-5] of Byte;
  F84: TVec3;
  function dep_00789CDC: TVec3;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TX = class;
TB = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TX;
end;
TX = class(TObject)
  F4: TL;
  function dep_0078A374: Integer;
  function dep_0078A03C(I: Integer): TItem;
  function sub_0078CE5C(A: Integer; B: TB; C: Integer): Single;
end;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TItem.dep_00789CDC: TVec3; begin end;
function TX.dep_0078A374: Integer; begin Result := 0; end;
function TX.dep_0078A03C(I: Integer): TItem; begin Result := nil; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_0078CE5C(A: Integer; B: TB; C: Integer): Single;
begin
  B := B; Self := Self; Self := Self;
  Result := -1;
  if (B <> nil) and (A >= 0) and (A <= F4.FC - 1) and (C >= 0) and (C <= B.F68.dep_0078A374 - 1) then
    Result := dep_004A3910(dep_0078A03C(A).F84, B.F68.dep_0078A03C(C).dep_00789CDC);
end;
end.
