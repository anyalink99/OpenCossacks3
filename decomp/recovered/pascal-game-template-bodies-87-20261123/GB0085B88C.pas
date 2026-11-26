unit GB0085B88C;
interface
type
TZ = class(TObject)
  function dep_004C0F1C(P: Integer): Integer;
end;
TY = class(TObject)
  F4: TZ;
end;
TX = class(TObject)
  function dep_0085ABF8: TY;
  function sub_0085B88C(P: Integer): Integer;
end;
implementation
function TZ.dep_004C0F1C(P: Integer): Integer; begin Result := 0; end;
function TX.dep_0085ABF8: TY; begin Result := nil; end;
function TX.sub_0085B88C(P: Integer): Integer;
var Y: TY;
begin
  Y := dep_0085ABF8;
  if Y <> nil then Result := Y.F4.dep_004C0F1C(P) else Result := -1;
end;
end.
