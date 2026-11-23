unit GB005B3980;
interface
type
TW005B3980_0 = class;
TV005B3980 = class;
TW005B3980_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV005B3980 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005B3980_0;
  function dep_005B3948(P0: Integer): Integer;
  function sub_005B3980: Integer;
end;
implementation
function TV005B3980.dep_005B3948(P0: Integer): Integer;
begin Result := 0; end;
function TV005B3980.sub_005B3980: Integer;
begin
  if FC.FC > 0 then begin
Result := dep_005B3948(0);
Exit;
end;
  Result := 0;
end;
end.
