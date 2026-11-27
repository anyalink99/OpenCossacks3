unit GB00418734d;
interface
function dep_0040EAA0(V: Int64): string;
function M(V: Int64; Kind: Integer; X: Integer; out P: WideString): Integer; stdcall;
implementation
function dep_0040EAA0(V: Int64): string; begin Result := ''; end;
function M(V: Int64; Kind: Integer; X: Integer; out P: WideString): Integer; stdcall;
begin
  if Kind <> $400 then Result := Integer($80004001)
  else begin
    P := dep_0040EAA0(V);
    Result := 0;
  end;
end;
end.
