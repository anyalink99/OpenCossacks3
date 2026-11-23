unit GB005682EC;
interface
type
TV005682EC = class;
TW005682EC_1 = class;
TW005682EC_2 = class;
TV005682EC = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00567E34(P0: Integer): TW005682EC_1;
  procedure sub_005682EC;
end;
TW005682EC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005682EC_2;
end;
TW005682EC_2 = class(TObject)
  procedure dep_005673D0;
end;
implementation
function TV005682EC.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005682EC.dep_00567E34(P0: Integer): TW005682EC_1;
begin Result := nil; end;
procedure TW005682EC_2.dep_005673D0;
begin end;
procedure TV005682EC.sub_005682EC;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00567E34(I1).FC.dep_005673D0;
end;
end;
end.
