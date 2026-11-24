unit GB00859088I0;
interface
type
TW00859088_0 = class;
TW00859088_1 = class;
TV00859088 = class;
TW00859088_0 = class(TObject)
  function dep_00895430(const P0: AnsiString): Integer;
end;
TW00859088_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00859088 = class(TObject)
  F4: TW00859088_1;
  function dep_008590E0(P0: Integer): Integer;
  procedure sub_00859088(A: TW00859088_0);
end;
procedure dep_00858CC4(P0: Integer; P1: Integer);
implementation
function TW00859088_0.dep_00895430(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV00859088.dep_008590E0(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00858CC4(P0: Integer; P1: Integer);
begin end;
procedure TV00859088.sub_00859088(A: TW00859088_0);
var I1: Integer;
begin
  if A = nil then Exit;
  for I1 := 0 to ((F4.FC) - 1) do begin
dep_00858CC4(dep_008590E0(I1), A.dep_00895430('*'));
end;
end;
end.
