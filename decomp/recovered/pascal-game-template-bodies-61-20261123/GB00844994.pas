unit GB00844994;
interface
type
TW00844994_0 = class;
TV00844994 = class;
TW00844994_2 = class;
TW00844994_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
  function dep_00846A44: AnsiString;
end;
TV00844994 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: array[0..2] of Byte;
  F1C: Integer;
  F20: TW00844994_2;
  F24: AnsiString;
  F28: AnsiString;
  procedure dep_008394B8(P0: TObject);
  procedure sub_00844994(A: TW00844994_0; B: Integer);
end;
TW00844994_2 = class(TObject)
  procedure dep_004E9A9C(P0: Integer; P1: Single);
end;
implementation
procedure TW00844994_0.V0;
begin end;
procedure TW00844994_0.V1;
begin end;
procedure TW00844994_0.V2;
begin end;
procedure TW00844994_0.V3(var P0; P1: Integer);
begin end;
function TW00844994_0.dep_00846A44: AnsiString;
begin Result := ''; end;
procedure TV00844994.dep_008394B8(P0: TObject);
begin end;
procedure TW00844994_2.dep_004E9A9C(P0: Integer; P1: Single);
begin end;
procedure TV00844994.sub_00844994(A: TW00844994_0; B: Integer);
var L4: Single;
begin
  if A = nil then Exit;
  dep_008394B8(A);
  A.V3(FC, 1);
  A.V3(F10, 4);
  A.V3(F14, 4);
  A.V3(F18, 1);
  A.V3(F19, 1);
  A.V3(F1C, 4);
  A.V3(L4, 4);
  F20.dep_004E9A9C(3, L4);
  A.V3(L4, 4);
  F20.dep_004E9A9C(2, L4);
  A.V3(L4, 4);
  F20.dep_004E9A9C(1, L4);
  A.V3(L4, 4);
  F20.dep_004E9A9C(0, L4);
  F24 := A.dep_00846A44;
  F28 := A.dep_00846A44;
end;
end.
