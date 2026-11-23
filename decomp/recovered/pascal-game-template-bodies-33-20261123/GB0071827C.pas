unit GB0071827C;
interface
type
TW0071827C_0 = class;
TW0071827C_1 = class;
TW0071827C_0 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
end;
TW0071827C_1 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: TW0071827C_0;
end;
TV0071827C = class(TObject) function sub_0071827C: Integer; end;
function dep_00705944: TW0071827C_1;
implementation
function dep_00705944: TW0071827C_1;
begin Result := nil; end;
function TV0071827C.sub_0071827C: Integer;
begin
  Result := dep_00705944.F94.F5C;
end;
end.
