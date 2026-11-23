unit GB00618CA8;
interface
type
TV00618CA8 = class;
TV00618CA8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  procedure sub_00618CA8(A: Integer);
end;
function dep_00863C3C(P0: Integer; P1: Integer): Integer;
implementation
function dep_00863C3C(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV00618CA8.sub_00618CA8(A: Integer);
var L0: Integer;
begin
  L0 := FC;
  if Pointer(L0) = nil then Exit;
  F10 := dep_00863C3C(L0, A);
end;
end.
