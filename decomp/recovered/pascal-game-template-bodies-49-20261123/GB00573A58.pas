unit GB00573A58;
interface
type
TW00573A58_0 = class;
TV00573A58 = class;
TW00573A58_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00573A58 = class(TObject)
  function dep_00573968: TW00573A58_0;
  procedure sub_00573A58(var A: AnsiString);
end;
implementation
function TV00573A58.dep_00573968: TW00573A58_0;
begin Result := nil; end;
procedure TV00573A58.sub_00573A58(var A: AnsiString);
begin
  if Pointer(dep_00573968) <> nil then begin
A := dep_00573968.F10;
Exit;
end;
  A := '';
end;
end.
