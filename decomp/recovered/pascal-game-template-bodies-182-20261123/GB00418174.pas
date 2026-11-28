unit GB00418174;
interface
function sub_00418174: Boolean;
implementation
type
TProc = procedure; stdcall;
function sub_00418174: Boolean;
var
  Code: array[0..1] of Byte;
begin
  Code[0] := $90;
  Code[1] := $C3;
  try
    TProc(@Code)();
    Result := False;
  except
    Result := True;
  end;
end;
end.
