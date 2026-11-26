unit GB00418814;
interface
function sub_00418814(A1: WordBool; A2, A3: Integer; out A4: WideString): Integer; stdcall;
function dep_0040CBFC(B: Boolean; U: Boolean): AnsiString;
implementation
function dep_0040CBFC(B: Boolean; U: Boolean): AnsiString; begin end;
function sub_00418814(A1: WordBool; A2, A3: Integer; out A4: WideString): Integer; stdcall;
begin
  if A2 <> $400 then
    Result := Integer($80004001)
  else begin
    A4 := dep_0040CBFC(A1, False);
    Result := 0;
  end;
end;
end.
