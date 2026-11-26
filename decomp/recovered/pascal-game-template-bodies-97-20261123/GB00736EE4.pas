unit GB00736EE4;
interface
type TB = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  F1D: Byte;
end;
TK = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B3D2C;
end;
TX = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Byte;
  function dep_00736B08: TB;
  procedure dep_005BA5C8(O: TK; A, B: Integer);
  procedure sub_00736EE4;
end;
function dep_005B3D08: TK;

implementation
procedure TK.dep_005B4544(A: Integer); begin end;
procedure TK.dep_005B3D2C; begin end;
function TX.dep_00736B08: TB; begin Result := nil; end;
procedure TX.dep_005BA5C8(O: TK; A, B: Integer); begin end;
function dep_005B3D08: TK; begin Result := nil; end;
procedure TX.sub_00736EE4;
var O: TK;
begin
  if FE8 = 1 then
  begin
    O := dep_005B3D08;
    try
      dep_00736B08.F1D := 1;
      O.dep_005B4544($456);
      dep_005BA5C8(O, 0, 1);
    finally
      O.dep_005B3D2C;
    end;
  end;
end;
end.
