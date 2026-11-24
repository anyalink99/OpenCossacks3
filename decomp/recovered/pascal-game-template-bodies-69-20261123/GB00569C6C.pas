unit GB00569C6C;
interface
type
TW00569C6C_0 = class;
TW00569C6C_1 = class;
TV00569C6C = class;
TW00569C6C_0 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW00569C6C_1;
end;
TW00569C6C_1 = class(TObject)
  function dep_005515FC(P0: Integer): Integer;
end;
TV00569C6C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00569C6C_0;
  procedure dep_0056A168(P0: Integer; P1: Byte);
  procedure sub_00569C6C(A: Integer; B: Byte);
end;
implementation
function TW00569C6C_1.dep_005515FC(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00569C6C.dep_0056A168(P0: Integer; P1: Byte);
begin end;
procedure TV00569C6C.sub_00569C6C(A: Integer; B: Byte);
begin
  dep_0056A168(FA0.F120.dep_005515FC(A), B);
end;
end.
