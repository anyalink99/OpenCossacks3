//@sub_008D0000
unit GB008D0000;
interface
var dep_00905A38: TextFile;
var dep_00905C05: Boolean;
procedure sub_008D0000;
implementation
{$I+}
procedure sub_008D0000;
begin
  if dep_00905C05 then begin
    Flush(dep_00905A38);
    CloseFile(dep_00905A38);
    dep_00905C05 := False;
  end;
end;
end.
