unit GB0086224C;
interface
type
TV0086224C = class;
TW0086224C_1 = class;
TW0086224C_2 = class;
TW0086224C_3 = class;
TV0086224C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00861F00(P0: Integer): TW0086224C_3;
  procedure sub_0086224C;
end;
TW0086224C_1 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0086224C_2;
end;
TW0086224C_2 = class(TObject)
  procedure dep_00514D60;
end;
TW0086224C_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0086224C_1;
end;
implementation
function TV0086224C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0086224C.dep_00861F00(P0: Integer): TW0086224C_3;
begin Result := nil; end;
procedure TW0086224C_2.dep_00514D60;
begin end;
procedure TV0086224C.sub_0086224C;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
dep_00861F00(I1).FC.F30.dep_00514D60;
end;
end;
end.
