unit GB00588474;
interface
type
TV00588474 = class;
TW00588474_1 = class;
TV00588474 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW00588474_1;
  procedure dep_005883E4(P0: Integer);
  procedure sub_00588474(A: Integer);
end;
TW00588474_1 = class(TObject)
  function dep_00585A2C(P0: Integer): Integer;
end;
implementation
procedure TV00588474.dep_005883E4(P0: Integer);
begin end;
function TW00588474_1.dep_00585A2C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00588474.sub_00588474(A: Integer);
begin
  dep_005883E4(F38.dep_00585A2C(A));
end;
end.
