unit GB006E5F34;
interface
type
TE = class(TObject)
  procedure dep_005E2AE0(A, B: Integer; C: Pointer);
end;
TG = class(TObject)
  function dep_00705FB8(A: Integer): Integer;
  function dep_00705F70(A: Integer): Integer;
  function dep_00705E48: TE;
end;
TH = record A: Integer; end;
PH = ^TH;
var
  dep_008FCB94: PH;
function dep_00895358(var H: TH; A, B: Integer; C: Integer): Pointer;
function dep_00705944: TG;
procedure sub_006E5F34(P8, PC, P10: Integer); stdcall;
implementation
procedure TE.dep_005E2AE0(A, B: Integer; C: Pointer); begin end;
function TG.dep_00705FB8(A: Integer): Integer; begin Result := 0; end;
function TG.dep_00705F70(A: Integer): Integer; begin Result := 0; end;
function TG.dep_00705E48: TE; begin Result := nil; end;
function dep_00895358(var H: TH; A, B: Integer; C: Integer): Pointer; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006E5F34(P8, PC, P10: Integer); stdcall;
var X: Pointer;
begin
  X := dep_00895358(dep_008FCB94^, 7, P10, 0);
  X := X; X := X;
  if dep_00705944.dep_00705FB8(PC) <> 0 then
    dep_00705944.dep_00705E48.dep_005E2AE0(P8, PC, X)
  else if dep_00705944.dep_00705F70(PC) <> 0 then
    dep_00705944.dep_00705E48.dep_005E2AE0(P8, PC, X)
  else
    dep_00705944.dep_00705E48.dep_005E2AE0(P8, 0, X);
end;
end.
