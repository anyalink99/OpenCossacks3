unit GB00685308;
interface
type
TC = class(TObject)
  procedure V0; virtual; abstract;
end;
TB = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: TC;
  function dep_005B72C0: Boolean;
end;
TA = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TB;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TG;
function dep_005B35B8(C: TC; A: Integer): Integer;
function sub_00685308(A: Integer): Integer; stdcall;
implementation
function dep_00705944: TG; begin Result := nil; end;
function dep_005B35B8(C: TC; A: Integer): Integer; begin Result := 0; end;
function TB.dep_005B72C0: Boolean; begin Result := False; end;
function sub_00685308(A: Integer): Integer; stdcall;
begin
  if dep_00705944.F4C.F6C.dep_005B72C0 then
    Result := dep_005B35B8(dep_00705944.F4C.F6C.F7C, A)
  else Result := -1;
end;
end.
