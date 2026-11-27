unit GB00517080;
interface
type
  TC005146D4 = class(TObject)
  end;
var
  dep_00902F34: TObject;
  dep_008F5EB8: array[0..4] of string;
procedure dep_004C4228(C: TClass);
procedure sub_00517080;
implementation
procedure dep_004C4228(C: TClass); begin end;
procedure sub_00517080;
begin end;
initialization
finalization
  dep_004C4228(TC005146D4);
  if dep_00902F34 <> nil then
  begin
    dep_00902F34.Free;
    dep_00902F34 := nil;
  end;
end.
