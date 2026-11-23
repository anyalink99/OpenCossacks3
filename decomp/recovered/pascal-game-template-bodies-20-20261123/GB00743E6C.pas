unit GB00743E6C;
interface
type
TV00743E6C = class;
TW00743E6C_1 = class;
TW00743E6C_2 = class;
TW00743E6C_3 = class;
TV00743E6C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00743E6C_3;
  function dep_00743DE8: Integer;
  function dep_00743E24(P0: Integer): TW00743E6C_2;
  procedure sub_00743E6C;
end;
TW00743E6C_1 = class(TObject)
  procedure dep_00890844(P0: TObject);
end;
TW00743E6C_2 = class(TObject)
  F4: TW00743E6C_1;
end;
TW00743E6C_3 = class(TObject)
  procedure dep_0089E128(P0: Integer);
end;
implementation
function TV00743E6C.dep_00743DE8: Integer;
begin Result := 0; end;
function TV00743E6C.dep_00743E24(P0: Integer): TW00743E6C_2;
begin Result := nil; end;
procedure TW00743E6C_1.dep_00890844(P0: TObject);
begin end;
procedure TW00743E6C_3.dep_0089E128(P0: Integer);
begin end;
procedure TV00743E6C.sub_00743E6C;
var L0: Integer;
begin
  L0 := dep_00743DE8;
  if L0 < 0 then Exit;
  dep_00743E24(L0).F4.dep_00890844(Self);
  FA0.dep_0089E128(L0);
end;
end.
