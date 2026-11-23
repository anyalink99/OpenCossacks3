unit GB005FF414;
interface
type
TW005FF414_0 = class;
TW005FF414_1 = class;
TW005FF414_2 = class;
TW005FF414_0 = class(TObject)
  Pad0: array[0..279] of Byte;
  F11C: Integer;
end;
TW005FF414_1 = class(TObject)
  function dep_00710280: TW005FF414_0;
end;
TW005FF414_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF414_1;
end;
function dep_00705944: TW005FF414_2;
function sub_005FF414(S0: Integer): Integer; stdcall;
implementation
function TW005FF414_1.dep_00710280: TW005FF414_0;
begin Result := nil; end;
function dep_00705944: TW005FF414_2;
begin Result := nil; end;
function sub_005FF414(S0: Integer): Integer; stdcall;
var T0: TW005FF414_0;
begin
  T0 := dep_00705944.F4C.dep_00710280;
  T0.F11C := S0;
  Result := Integer(T0);
end;
end.
