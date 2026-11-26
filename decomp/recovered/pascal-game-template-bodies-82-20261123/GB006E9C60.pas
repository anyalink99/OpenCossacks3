unit GB006E9C60;
interface
type
TQ = class(TObject)
  procedure dep_00895878;
end;
TF = class(TObject)
  function dep_00895430(P: Pointer): TQ;
end;
TG = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TF;
  F74: TQ;
end;
function dep_00705944: TG;
function sub_006E9C60(P: Pointer): TQ; stdcall;
implementation
procedure TQ.dep_00895878; begin end;
function TF.dep_00895430(P: Pointer): TQ; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006E9C60(P: Pointer): TQ; stdcall;
begin
  if P <> nil then begin
    dep_00705944.F74 := dep_00705944.F70.dep_00895430(P);
    dep_00705944.F74.dep_00895878;
  end else
    dep_00705944.F74 := nil;
  Result := dep_00705944.F74;
end;
end.
