unit GB00418504;
interface
function sub_00418504(const W: WideString; P2: Integer; P3: Integer; P4: Integer): HResult; stdcall;
function dep_0040EB54(const S: AnsiString; X: Integer): Integer;
var
  dep_008F2FB4: array[0..127] of HResult;
implementation
function dep_0040EB54(const S: AnsiString; X: Integer): Integer; begin Result := 0; end;
function sub_00418504(const W: WideString; P2: Integer; P3: Integer; P4: Integer): HResult; stdcall;
begin
  if P2 <> $400 then Result := HResult($80004001)
  else begin
    Result := dep_008F2FB4[dep_0040EB54(W, P4) and $7F];
  end;
end;
end.
