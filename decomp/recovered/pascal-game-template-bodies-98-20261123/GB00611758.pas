unit GB00611758;
interface
function dep_0040836C(P: PChar): Integer; stdcall;
function sub_00611758(const S: AnsiString): Integer; stdcall;
implementation
function dep_0040836C(P: PChar): Integer; stdcall; begin Result := 0; end;
function sub_00611758(const S: AnsiString): Integer; stdcall;
begin
  try
    Result := dep_0040836C(PChar(S));
  except
    Result := 0;
  end;
end;
end.
