unit GB0060DE5C;
interface
function sub_0060DE5C(Obj: TObject): AnsiString; pascal;
implementation
function sub_0060DE5C(Obj: TObject): AnsiString; pascal;
begin
  if (Integer(Obj) > 0) and (Obj <> nil) then
    Result := Obj.ClassName
  else
    Result := '';
end;
end.
