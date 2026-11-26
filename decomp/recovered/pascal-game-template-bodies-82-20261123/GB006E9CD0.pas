unit GB006E9CD0;
interface
type
TM = class(TObject)
  function dep_008959F8(A: Integer): TObject;
end;
TG = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TM;
  F74: TObject;
end;
function dep_00705944: TG;
procedure sub_006E9CD0(A: Integer); stdcall;
implementation
function TM.dep_008959F8(A: Integer): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006E9CD0(A: Integer); stdcall;
var T: TObject;
begin
  T := dep_00705944.F70.dep_008959F8(A);
  if T <> nil then begin
    if dep_00705944.F74 = T then dep_00705944.F74 := nil;
    T.Free;
  end;
end;
end.
