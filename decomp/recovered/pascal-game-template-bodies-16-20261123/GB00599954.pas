unit GB00599954;
interface
type
TV00599954 = class;
TW00599954_1 = class;
TV00599954 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00599954_1;
  function dep_00599B04: Integer;
  procedure sub_00599954(A: Integer);
end;
TW00599954_1 = class(TObject)
  function dep_00424D50(P0: Integer): Integer;
  procedure dep_00424BF0(P0: Integer);
end;
procedure dep_00597DC4(P0: Integer; P1: Byte);
implementation
function TV00599954.dep_00599B04: Integer;
begin Result := 0; end;
function TW00599954_1.dep_00424D50(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00599954_1.dep_00424BF0(P0: Integer);
begin end;
procedure dep_00597DC4(P0: Integer; P1: Byte);
begin end;
procedure TV00599954.sub_00599954(A: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_00599B04 then Exit;
  dep_00597DC4(F30.dep_00424D50(A), 1);
  F30.dep_00424BF0(A);
end;
end.
