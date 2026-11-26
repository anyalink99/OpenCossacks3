unit GB00607E84;
interface
function dep_004082FC: Cardinal; stdcall;
function sub_00607E84: Boolean;
implementation
function dep_004082FC: Cardinal; stdcall; begin Result := 0; end;
function sub_00607E84: Boolean;
begin
  try
    Result := dep_004082FC >= $6030000;
  except
    Result := False;
  end;
end;
end.
