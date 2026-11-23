unit GB005FF348;
interface
type
TW005FF348_0 = class;
TW005FF348_1 = class;
TW005FF348_2 = class;
TW005FF348_0 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: Byte;
end;
TW005FF348_1 = class(TObject)
  function dep_00710280: TW005FF348_0;
end;
TW005FF348_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF348_1;
end;
function dep_00705944: TW005FF348_2;
function sub_005FF348(S0: Byte): Integer; stdcall;
implementation
function TW005FF348_1.dep_00710280: TW005FF348_0;
begin Result := nil; end;
function dep_00705944: TW005FF348_2;
begin Result := nil; end;
function sub_005FF348(S0: Byte): Integer; stdcall;
var T0: TW005FF348_0;
begin
  T0 := dep_00705944.F4C.dep_00710280;
  T0.F120 := S0;
  Result := Integer(T0);
end;
end.
