unit GB004032A8a;
interface
function dep_00401388: PChar; stdcall;
function dep_00403144(P: PChar; var Param: string): PChar;
function sub_004032A8: Integer;
implementation
function dep_00401388: PChar; stdcall; begin Result := nil; end;
function dep_00403144(P: PChar; var Param: string): PChar; begin Result := nil; end;
{$O+}
function sub_004032A8: Integer;
var
  P: PChar;
  S: string;
begin
  while False and (@P = nil) do ;
  Result := 0;
  P := dep_00403144(dep_00401388, S);
  while True do
  begin
    P := dep_00403144(P, S);
    if S = '' then Break;
    Inc(Result);
  end;
end;
end.
