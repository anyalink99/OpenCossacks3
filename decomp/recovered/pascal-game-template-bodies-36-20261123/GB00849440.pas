unit GB00849440;
interface
type
TW00849440_0 = class;
TV00849440 = class;
TW00849440_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00849440 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_00425DDC: Integer;
  function dep_00849334(P0: Integer): Integer;
  procedure sub_00849440(A: TW00849440_0);
end;
procedure dep_00848D8C(P0: Integer; P1: TObject);
implementation
procedure TW00849440_0.V0;
begin end;
procedure TW00849440_0.V1;
begin end;
procedure TW00849440_0.V2;
begin end;
procedure TW00849440_0.V3;
begin end;
procedure TW00849440_0.V4(var P0; P1: Integer);
begin end;
function TV00849440.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00849440.dep_00849334(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00848D8C(P0: Integer; P1: TObject);
begin end;
procedure TV00849440.sub_00849440(A: TW00849440_0);
var S4: Integer; I0: Integer;
begin
  if A = nil then Exit;
  A.V4(F18, 4);
  S4 := dep_00425DDC;
  A.V4(S4, 4);
  for I0 := 0 to (S4 - 1) do begin
dep_00848D8C(dep_00849334(I0), A);
end;
end;
end.
