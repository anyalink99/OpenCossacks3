unit GB00737034;
interface
type TR = class(TObject)
  Pad: array[0..$1D-5] of Byte;
  F1D: Byte;
end;
TQ = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B3D2C;
end;
TX = class(TObject)
  Pad: array[0..$E8-5] of Byte;
  FE8: Byte;
  function dep_00736B08: TR;
  procedure dep_005BA5C8(O: TQ; C: Integer; D: Integer);
  procedure sub_00737034;
end;
function dep_005B3D08: TQ;
implementation
procedure TQ.dep_005B4544(N: Integer); begin end;
procedure TQ.dep_005B3D2C; begin end;
function TX.dep_00736B08: TR; begin Result := nil; end;
procedure TX.dep_005BA5C8(O: TQ; C: Integer; D: Integer); begin end;
function dep_005B3D08: TQ; begin Result := nil; end;
procedure TX.sub_00737034;
var O: TQ;
begin
  if (FE8 = 1) or (FE8 = 2) then begin
    O := dep_005B3D08;
    try
      FE8 := 2;
      dep_00736B08.F1D := 2;
      O.dep_005B4544($461);
      dep_005BA5C8(O, 0, 1);
    finally
      O.dep_005B3D2C;
    end;
  end;
end;
end.
