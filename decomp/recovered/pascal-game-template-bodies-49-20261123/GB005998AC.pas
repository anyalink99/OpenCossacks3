unit GB005998AC;
interface
type
TV005998AC = class;
TW005998AC_1 = class;
TV005998AC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  function dep_00599988(P0: Integer): TW005998AC_1;
  procedure sub_005998AC(var A: AnsiString);
end;
TW005998AC_1 = class(TObject)
  F4: AnsiString;
end;
implementation
function TV005998AC.dep_00599988(P0: Integer): TW005998AC_1;
begin Result := nil; end;
procedure TV005998AC.sub_005998AC(var A: AnsiString);
begin
  if Pointer(dep_00599988(F34)) <> nil then begin
A := dep_00599988(F34).F4;
Exit;
end;
  A := '';
end;
end.
