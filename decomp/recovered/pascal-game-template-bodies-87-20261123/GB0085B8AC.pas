unit GB0085B8AC;
interface
type
TQ = class(TObject)
  function dep_004C0F3C(P: Pointer): Integer;
end;
TR = class(TObject)
  F4: TQ;
end;
TXLightShader = class(TObject)
  function dep_0085ABF8: TR;
  function sub_0085B8AC(P: Pointer): Integer;
end;
implementation
function TQ.dep_004C0F3C(P: Pointer): Integer; begin Result := 0; end;
function TXLightShader.dep_0085ABF8: TR; begin Result := nil; end;
function TXLightShader.sub_0085B8AC(P: Pointer): Integer;
var L: TR;
begin
  L := dep_0085ABF8;
  if L <> nil then Result := L.F4.dep_004C0F3C(P) else Result := -1;
end;
end.