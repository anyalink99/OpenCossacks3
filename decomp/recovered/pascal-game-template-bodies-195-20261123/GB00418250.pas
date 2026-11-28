unit GB00418250;
interface
var dep_008FFC4C: function: Integer; stdcall;
  dep_008FFC50: Integer;
procedure sub_00418250;
implementation

procedure sub_00418250;
begin
  try
    if Assigned(dep_008FFC4C) then
      dep_008FFC50 := dep_008FFC4C and $7F
    else
      dep_008FFC50 := -1;
  except
    dep_008FFC50 := -1;
  end;
end;
end.
