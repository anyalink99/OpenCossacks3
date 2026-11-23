unit GB0058840C;
interface
type
TV0058840C = class;
TW0058840C_1 = class;
TV0058840C = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0058840C_1;
  Pad1: array[0..3] of Byte;
  F40: Integer;
  function sub_0058840C: Integer;
end;
TW0058840C_1 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(P0: Integer): Integer;
end;
implementation
function TW0058840C_1.dep_00585A24: Integer;
begin Result := 0; end;
function TW0058840C_1.dep_005859F0(P0: Integer): Integer;
begin Result := 0; end;
function TV0058840C.sub_0058840C: Integer;
var L0: Integer;
begin
  L0 := F40;
  if L0 >= 0 then begin
if L0 < F38.dep_00585A24 then begin
Result := F38.dep_005859F0(F40);
Exit;
end;
end;
  Result := 0;
end;
end.
