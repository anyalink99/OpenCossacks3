unit GB004187A4;
interface
function sub_004187A4(V: Int64; P3: Integer; P4: Integer; out W: WideString): HResult; stdcall;
function dep_0040FC84(V: Int64): AnsiString;
implementation
function dep_0040FC84(V: Int64): AnsiString; begin end;
function sub_004187A4(V: Int64; P3: Integer; P4: Integer; out W: WideString): HResult; stdcall;
begin
  if P3 <> $400 then Result := HResult($80004001)
  else begin
    W := dep_0040FC84(V);
    Result := 0;
  end;
end;
end.
