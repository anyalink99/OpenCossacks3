unit GB006C5510;
interface
type
TS = class(TObject)
  Pad: array[0..$B4-5] of Byte;
  FB4: TS;
  function dep_0051FCB0(A: Integer): Pointer;
end;
function dep_00705944: TS;
function sub_006C5510(A1: Integer; A2: Boolean): Pointer; stdcall;
implementation
function TS.dep_0051FCB0(A: Integer): Pointer; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
function sub_006C5510(A1: Integer; A2: Boolean): Pointer; stdcall;
begin
  if not A2 then Result := dep_00705944.dep_0051FCB0(A1)
  else if dep_00705944.FB4 <> nil then Result := dep_00705944.FB4.dep_0051FCB0(A1)
  else Result := nil;
end;
end.
