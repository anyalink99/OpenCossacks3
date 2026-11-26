unit GB007C4EA4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TA = class(TObject)
  procedure dep_00568FF8(const P: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007C4EA4(const P: TVec3);
end;
implementation
procedure TA.dep_00568FF8(const P: TVec3); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007C4EA4(const P: TVec3);
var I: Integer;
begin
  FA4.dep_00568FF8(P);
  for I := 1 to dep_004C9D90 - 1 do
    dep_004C9D70(I).FA4.dep_00568FF8(P);
end;
end.
