unit GB005B5E88;
interface
type TK = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B3D2C;
end;
TY = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TY;
  Pad0: array[0..$1C-13] of Byte;
  F1C: Byte;
  Pad1: array[0..$80-$1D-1] of Byte;
  F80: Integer;
  function dep_005B72C0: Boolean;
  procedure sub_005B5E88;
end;
function dep_005B3D08: TK;

implementation
procedure TK.dep_005B4544(A: Integer); begin end;
procedure TK.dep_005B41B8(A, B, C: Integer); begin end;
procedure TK.dep_005B3D2C; begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
function dep_005B3D08: TK; begin Result := nil; end;
procedure TX.sub_005B5E88;
var O: TK;
begin
  if dep_005B72C0 and (F1C in [2..3]) then
  begin
    O := nil;
    try
      O := dep_005B3D08;
      O.dep_005B4544($1AF);
      O.dep_005B41B8(F80, 0, F8.F90);
    finally
      O.dep_005B3D2C;
    end;
  end;
end;
end.
