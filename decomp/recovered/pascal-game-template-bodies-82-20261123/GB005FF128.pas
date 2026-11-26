unit GB005FF128;
interface
type
TD = class(TObject)
  function dep_0084707C: AnsiString;
end;
TC = class(TObject)
  function dep_00597F88: TD;
end;
TP = class(TObject)
  function dep_005999B0(A: Integer): TC;
end;
TS = class(TObject)
  function dep_00705DF4: TP;
end;
function dep_00705944: TS;
function sub_005FF128(A1: Integer): AnsiString; pascal;
implementation
function TD.dep_0084707C: AnsiString; begin end;
function TC.dep_00597F88: TD; begin Result := nil; end;
function TP.dep_005999B0(A: Integer): TC; begin Result := nil; end;
function TS.dep_00705DF4: TP; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
function sub_005FF128(A1: Integer): AnsiString; pascal;
begin
  if dep_00705944.dep_00705DF4 <> nil then
    Result := dep_00705944.dep_00705DF4.dep_005999B0(A1).dep_00597F88.dep_0084707C
  else
    Result := '';
end;
end.
