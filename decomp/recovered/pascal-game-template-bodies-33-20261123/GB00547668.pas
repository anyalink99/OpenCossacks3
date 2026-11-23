unit GB00547668;
interface
type
TV00547668 = class;
TW00547668_1 = class;
TW00547668_2 = class;
TV00547668 = class(TObject)
  function dep_00547654: Integer;
  function dep_00547620(P0: Integer): TW00547668_1;
  function sub_00547668: Integer;
end;
TW00547668_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00547668_2;
end;
TW00547668_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV00547668.dep_00547654: Integer;
begin Result := 0; end;
function TV00547668.dep_00547620(P0: Integer): TW00547668_1;
begin Result := nil; end;
function TV00547668.sub_00547668: Integer;
begin
  if dep_00547654 > 0 then begin
if dep_00547620(0).FC <> nil then begin
Result := dep_00547620(0).FC.FC;
Exit;
end;
end;
  Result := 0;
end;
end.
