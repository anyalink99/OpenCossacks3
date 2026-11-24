unit GB00859E7CI0;
interface
type
TW00859E7C_0 = class;
TV00859E7C = class;
TW00859E7C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004AA618(P0: Integer): Integer;
  procedure dep_004AA680(P0: Integer);
end;
TV00859E7C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00859E7C_0;
  procedure sub_00859E7C(A: Integer);
end;
implementation
function TW00859E7C_0.dep_004AA618(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00859E7C_0.dep_004AA680(P0: Integer);
begin end;
procedure TV00859E7C.sub_00859E7C(A: Integer);
var I1: Integer;
begin
  for I1 := 0 to ((F18.F8) - 1) do begin
if A = F18.dep_004AA618(I1) then Exit;
end;
  F18.dep_004AA680(A);
end;
end.
