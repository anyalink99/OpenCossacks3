unit GB006BBD3C;
interface
type
TW006BBD3C_0 = class;
TW006BBD3C_1 = class;
TW006BBD3C_2 = class;
TW006BBD3C_0 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW006BBD3C_1;
  function dep_00710280: Integer;
end;
TW006BBD3C_1 = class(TObject)
  function dep_00835268: Integer;
end;
TW006BBD3C_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBD3C_0;
end;
TV006BBD3C = class(TObject) function sub_006BBD3C: Boolean; end;
function dep_00705944: TW006BBD3C_2;
implementation
function TW006BBD3C_0.dep_00710280: Integer;
begin Result := 0; end;
function TW006BBD3C_1.dep_00835268: Integer;
begin Result := 0; end;
function dep_00705944: TW006BBD3C_2;
begin Result := nil; end;
function TV006BBD3C.sub_006BBD3C: Boolean;
var L0: Integer;
begin
  L0 := dep_00705944.F4C.F88.dep_00835268;
  Result := (L0 = dep_00705944.F4C.dep_00710280);
end;
end.
