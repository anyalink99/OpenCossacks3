{$H+,I-,R-,O+,W-}
unit GB00403310_VRV1;
interface
function dep_00401388: PChar; stdcall;
function dep_004013A0(Module: Integer; Filename: PChar;
  Size: Integer): Integer; stdcall;
function dep_00403144(P: PChar; var Param: string): PChar;
function ParamStr(Index: Integer): string;
implementation
function dep_00401388: PChar; stdcall;
begin
end;
function dep_004013A0(Module: Integer; Filename: PChar;
  Size: Integer): Integer; stdcall;
begin
end;
function dep_00403144(P: PChar; var Param: string): PChar;
begin
end;
function ParamStr(Index: Integer): string;
var
  P: PChar;
  Buffer: array[0..260] of Char;
begin
  Result := '';
  if Index = 0 then
    SetString(Result, Buffer, dep_004013A0(0, Buffer, SizeOf(Buffer)))
  else
  begin
    P := dep_00401388;
    while True do
    begin
      P := dep_00403144(P, Result);
      if (Index = 0) or (Result = '') then Break;
      Dec(Index);
    end;
  end;
end;
end.
