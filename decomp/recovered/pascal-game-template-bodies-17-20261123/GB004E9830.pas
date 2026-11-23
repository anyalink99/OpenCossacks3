unit GB004E9830;
interface
type
TV004E9830 = class;
TV004E9830 = class(TObject)
  procedure sub_004E9830;
end;
var dep_00902EC4: Integer;
var dep_00902EC8: Integer;
function dep_00424DAC(P0: Integer; P1: TObject): Integer;
procedure dep_00424BF0(P0: Integer; P1: Integer);
implementation
function dep_00424DAC(P0: Integer; P1: TObject): Integer;
begin Result := 0; end;
procedure dep_00424BF0(P0: Integer; P1: Integer);
begin end;
procedure TV004E9830.sub_004E9830;
var L0: Integer;
begin
  if Pointer(dep_00902EC4) = nil then Exit;
  L0 := dep_00424DAC(dep_00902EC8, Self);
  if L0 < 0 then Exit;
  dep_00424BF0(dep_00902EC4, L0);
  dep_00424BF0(dep_00902EC8, L0);
end;
end.
