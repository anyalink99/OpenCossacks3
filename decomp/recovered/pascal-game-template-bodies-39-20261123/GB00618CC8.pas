unit GB00618CC8;
interface
type
TV00618CC8 = class;
TW00618CC8_1 = class;
TW00618CC8_2 = class;
TV00618CC8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00618CC8_2;
  Pad1: array[0..11] of Byte;
  F1C: Byte;
  function dep_004CC5C8: TW00618CC8_1;
  procedure dep_00618C1C(P0: Integer);
  procedure dep_00618C34(P0: Integer);
  procedure sub_00618CC8(A: Boolean);
end;
TW00618CC8_1 = class(TObject)

end;
TW00618CC8_2 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
end;
TC007C3160 = class(TW00618CC8_1) end;
function dep_007D0280(P0: TObject): Integer;
function dep_0056A838(P0: Integer; P1: Integer): Integer;
implementation
function TV00618CC8.dep_004CC5C8: TW00618CC8_1;
begin Result := nil; end;
procedure TV00618CC8.dep_00618C1C(P0: Integer);
begin end;
procedure TV00618CC8.dep_00618C34(P0: Integer);
begin end;
function dep_007D0280(P0: TObject): Integer;
begin Result := 0; end;
function dep_0056A838(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV00618CC8.sub_00618CC8(A: Boolean);
begin
  if A = Boolean(F1C) then Exit;
  if FC = nil then Exit;
  if not (dep_004CC5C8 is TC007C3160) then Exit;
  if A then begin
dep_00618C1C(dep_0056A838(dep_007D0280(dep_004CC5C8), FC.F20));
end else begin
dep_00618C34(dep_0056A838(dep_007D0280(dep_004CC5C8), FC.F20));
end;
end;
end.
