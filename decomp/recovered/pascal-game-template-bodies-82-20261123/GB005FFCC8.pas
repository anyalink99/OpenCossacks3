unit GB005FFCC8;
interface
type
TV = class(TObject)
  Pad0: array[0..$1C8-5] of Byte;
  F1C8: Byte;
end;
TM = class(TObject)
  function dep_00710280: TV;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
end;
function dep_00705944: TG;
function dep_00847184(B: Byte): AnsiString;
function sub_005FFCC8: AnsiString; stdcall;
implementation
function TM.dep_00710280: TV; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_00847184(B: Byte): AnsiString; begin end;
function sub_005FFCC8: AnsiString; stdcall;
begin
  if dep_00705944.F4C <> nil then
    Result := dep_00847184(dep_00705944.F4C.dep_00710280.F1C8)
  else
    Result := '';
end;
end.
