unit GB008911AC;
interface
type TSH = packed record
  Wnd: Integer;
  wFunc: Integer;
  pFrom: PChar;
  pTo: PChar;
  fFlags: Word;
  fAborted: LongBool;
  hNameMappings: Pointer;
  lpszProgressTitle: PChar;
end;
function dep_00411B58(const S: string): string;
function dep_0043DC34(var R: TSH): Integer; stdcall;
function sub_008911AC(S: string): Boolean;
implementation
function dep_00411B58(const S: string): string; begin Result := ''; end;
function dep_0043DC34(var R: TSH): Integer; stdcall; begin Result := 0; end;
function sub_008911AC(S: string): Boolean;
var SA: Pointer absolute S; R: TSH; RA: Pointer absolute R; T: string;
begin
  try
    FillChar(R, SizeOf(R), 0);
    R.wFunc := 3;
    T := dep_00411B58(S);
    T := T + #0;
    R.pFrom := PChar(T);
    R.fFlags := $414;
    Result := dep_0043DC34(R) = 0;
  except
    Result := False;
  end;
end;
end.
