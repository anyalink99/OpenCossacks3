unit GB00408F30;
interface
function dep_004082F4: Longint; stdcall;
function GetCurrentTime: Longint;
implementation
function dep_004082F4: Longint; stdcall; begin Result := 0; end;
function GetCurrentTime: Longint;
begin
  Result := dep_004082F4;
end;
end.
