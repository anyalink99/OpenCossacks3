{$H+,I-,R-,O+,W-}
unit GB004032A8_VRV2;
interface
function dep_00401388: PChar; stdcall;
function dep_00403144(P: PChar; var Param: string): PChar;
function ParamCount: Integer;
implementation
function dep_00401388: PChar; stdcall; begin Result := nil; end;
function dep_00403144(P: PChar; var Param: string): PChar; begin Result := nil; end;
function ParamCount: Integer;
var
  P: PChar;
  S: string;
begin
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
