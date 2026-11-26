unit GB006EA9A8;
interface
type
PStr = ^AnsiString;
TC = class(TObject)
  procedure dep_00896BAC(A: Integer; B: Integer; var S: AnsiString);
end;
TOb = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TC;
end;
function dep_00705944: TOb;
var dep_008FC930: PStr;
procedure sub_006EA9A8(var S: AnsiString; A: Integer); stdcall;
implementation
procedure TC.dep_00896BAC(A: Integer; B: Integer; var S: AnsiString); begin end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_006EA9A8(var S: AnsiString; A: Integer); stdcall;
begin
  if dep_00705944.F74 <> nil then
    dep_00705944.F74.dep_00896BAC(A, 0, S)
  else
    S := dep_008FC930^;
end;
end.
