unit GB00674358;
interface
type
TP = class(TObject)
  procedure dep_0076FC88(O: TObject; B: Integer);
end;
TN = class(TObject)
  function dep_00710248: TP;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  function dep_007061C8(A: Integer): TObject;
end;
var
  dep_0057D4EC: TClass;
function dep_00705944: TG;
function sub_00674358(A, B: Integer): TObject; stdcall;
implementation
procedure TP.dep_0076FC88(O: TObject; B: Integer); begin end;
function TN.dep_00710248: TP; begin Result := nil; end;
function TG.dep_007061C8(A: Integer): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00674358(A, B: Integer): TObject; stdcall;
var O: TObject;
begin
  if dep_00705944.F4C <> nil then begin
    O := dep_00705944.dep_007061C8(A);
    if (O <> nil) and (O is dep_0057D4EC) then
      dep_00705944.F4C.dep_00710248.dep_0076FC88(O, B);
  end;
end;
end.
