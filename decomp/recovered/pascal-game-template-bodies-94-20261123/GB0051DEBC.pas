unit GB0051DEBC;
interface
function sub_0051DEBC(const S: AnsiString): Single; stdcall;
function dep_0040EAD0(const S: AnsiString; const D: Extended): Extended;
implementation
function dep_0040EAD0(const S: AnsiString; const D: Extended): Extended; begin Result := 0; end;
function sub_0051DEBC(const S: AnsiString): Single; stdcall;
begin
  Result := dep_0040EAD0(S, 0);
end;
end.
