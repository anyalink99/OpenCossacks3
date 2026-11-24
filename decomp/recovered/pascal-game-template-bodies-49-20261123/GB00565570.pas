unit GB00565570;
interface
type
TW00565570_0 = class;
TV00565570 = class;
TW00565570_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TV00565570 = class(TObject)
  function dep_005656C0: TW00565570_0;
  procedure sub_00565570(var A: AnsiString);
end;
implementation
function TV00565570.dep_005656C0: TW00565570_0;
begin Result := nil; end;
procedure TV00565570.sub_00565570(var A: AnsiString);
begin
  if Pointer(dep_005656C0) <> nil then begin
A := dep_005656C0.F8;
Exit;
end;
  A := '';
end;
end.
