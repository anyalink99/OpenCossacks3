unit GB0060DDE0;
interface
type
TW0060DDE0_0 = class;
TW0060DDE0_0 = class(TObject)
  Pad0: array[0..82] of Byte;
  F57: Byte;
end;
TV0060DDE0 = class(TObject) function sub_0060DDE0: Byte; end;
function dep_008CE248: TW0060DDE0_0;
implementation
function dep_008CE248: TW0060DDE0_0;
begin Result := nil; end;
function TV0060DDE0.sub_0060DDE0: Byte;
begin
  Result := dep_008CE248.F57;
end;
end.
