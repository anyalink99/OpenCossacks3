unit GB0052F588;
interface
type
TW0052F588_0 = class;
TV0052F588 = class;
TW0052F588_0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
end;
TV0052F588 = class(TObject)
  function dep_0052F550: TW0052F588_0;
  function sub_0052F588: Integer;
end;
implementation
function TV0052F588.dep_0052F550: TW0052F588_0;
begin Result := nil; end;
function TV0052F588.sub_0052F588: Integer;
begin
  if Pointer(dep_0052F550) = nil then begin
Result := 0;
Exit;
end;
  Result := dep_0052F550.F48;
end;
end.
