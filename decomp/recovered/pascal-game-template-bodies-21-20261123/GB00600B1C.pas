unit GB00600B1C;
interface
type
TW00600B1C_0 = class;
TW00600B1C_1 = class;
TW00600B1C_2 = class;
TW00600B1C_0 = class(TObject)
  Pad0: array[0..963] of Byte;
  F3C8: Integer;
end;
TW00600B1C_1 = class(TObject)
  function dep_00710280: TW00600B1C_0;
end;
TW00600B1C_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00600B1C_1;
end;
function dep_00705944: TW00600B1C_2;
function sub_00600B1C(S0: Integer): Integer; stdcall;
implementation
function TW00600B1C_1.dep_00710280: TW00600B1C_0;
begin Result := nil; end;
function dep_00705944: TW00600B1C_2;
begin Result := nil; end;
function sub_00600B1C(S0: Integer): Integer; stdcall;
var T0: TW00600B1C_0;
begin
  T0 := dep_00705944.F4C.dep_00710280;
  T0.F3C8 := S0;
  Result := Integer(T0);
end;
end.
