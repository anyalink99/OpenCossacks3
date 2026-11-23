unit GB00629D4C;
interface
type
TW00629D4C_0 = class;
TV00629D4C = class;
TW00629D4C_2 = class;
TW00629D4C_3 = class;
TW00629D4C_0 = class(TObject)
  F4: TW00629D4C_2;
end;
TV00629D4C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00629D4C_3;
  function dep_00629E8C(P0: Integer): TW00629D4C_0;
  procedure sub_00629D4C(A: Integer);
end;
TW00629D4C_2 = class(TObject)

end;
TW00629D4C_3 = class(TObject)
  procedure dep_0089E128(P0: Integer);
end;
implementation
function TV00629D4C.dep_00629E8C(P0: Integer): TW00629D4C_0;
begin Result := nil; end;
procedure TW00629D4C_3.dep_0089E128(P0: Integer);
begin end;
procedure TV00629D4C.sub_00629D4C(A: Integer);
var T0: TW00629D4C_0;
begin
  T0 := dep_00629E8C(A);
  if T0 = nil then Exit;
  if T0.F4 <> nil then begin
T0.F4.Free;
end;
  FC.dep_0089E128(A);
end;
end.
