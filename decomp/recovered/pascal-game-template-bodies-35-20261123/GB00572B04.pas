unit GB00572B04;
interface
type
TV00572B04 = class;
TW00572B04_1 = class;
TV00572B04 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00572B04_1;
  function sub_00572B04(A: AnsiString; B: Integer): Integer;
end;
TW00572B04_1 = class(TObject)
  function dep_00573F58(const P0: AnsiString): Integer;
end;
implementation
function TW00572B04_1.dep_00573F58(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV00572B04.sub_00572B04(A: AnsiString; B: Integer): Integer;
var L0: Integer;
begin
  L0 := F34.dep_00573F58(A);
  Result := L0;
end;
end.
