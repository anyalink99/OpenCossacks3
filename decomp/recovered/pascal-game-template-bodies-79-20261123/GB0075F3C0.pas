unit GB0075F3C0;
interface
type
TC0050BB9C = class(TObject) end;
TC00884D4C = class(TObject) end;
TC008816B0 = class(TObject) end;
TC0087DDD8 = class(TObject) end;
TC00879480 = class(TObject) end;
TC00801DBC = class(TObject) end;
TC007FEA4C = class(TObject) end;
TC007F8858 = class(TObject) end;
TC007EC8C4 = class(TObject) end;
TV0075F3C0 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TObject;
  function GetPFXType: Byte;
end;
implementation
function TV0075F3C0.GetPFXType: Byte;
begin
  if F10 is TC0050BB9C then Result := 1
  else if F10 is TC00884D4C then Result := 2
  else if F10 is TC008816B0 then Result := 3
  else if F10 is TC0087DDD8 then Result := 4
  else if F10 is TC00879480 then Result := 5
  else if F10 is TC00801DBC then Result := 6
  else if F10 is TC007FEA4C then Result := 7
  else if F10 is TC007F8858 then Result := 8
  else if F10 is TC007EC8C4 then Result := 9
  else Result := 0;
end;
end.
