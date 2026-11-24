unit GB00618C64;
interface
type
TV00618C64 = class;
TW00618C64_1 = class;
TW00618C64_2 = class;
TV00618C64 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00618C64_1;
  F10: Integer;
  procedure sub_00618C64(var A: AnsiString);
end;
TW00618C64_1 = class(TObject)
  function dep_00863AA0(P0: Integer): TW00618C64_2;
end;
TW00618C64_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
function dep_00863B54(P0: TObject): Integer;
implementation
function TW00618C64_1.dep_00863AA0(P0: Integer): TW00618C64_2;
begin Result := nil; end;
function dep_00863B54(P0: TObject): Integer;
begin Result := 0; end;
procedure TV00618C64.sub_00618C64(var A: AnsiString);
var L0: TW00618C64_1;
begin
  L0 := FC;
  if (L0 <> nil) and (F10 >= 0) and (dep_00863B54(L0) > F10) then begin
A := FC.dep_00863AA0(F10).F8;
end else begin
A := '';
end;
end;
end.
