unit GB00600A68;
interface
type
TW00600A68_0 = class;
TW00600A68_1 = class;
TW00600A68_2 = class;
TW00600A68_0 = class(TObject)
  Pad0: array[0..951] of Byte;
  F3BC: Byte;
end;
TW00600A68_1 = class(TObject)
  function dep_00710280: TW00600A68_0;
end;
TW00600A68_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00600A68_1;
end;
function dep_00705944: TW00600A68_2;
function sub_00600A68(S0: Byte): Integer; stdcall;
implementation
function TW00600A68_1.dep_00710280: TW00600A68_0;
begin Result := nil; end;
function dep_00705944: TW00600A68_2;
begin Result := nil; end;
function sub_00600A68(S0: Byte): Integer; stdcall;
var T0: TW00600A68_0;
begin
  T0 := dep_00705944.F4C.dep_00710280;
  T0.F3BC := S0;
  Result := Integer(T0);
end;
end.
