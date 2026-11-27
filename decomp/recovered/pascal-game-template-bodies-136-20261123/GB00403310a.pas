unit GB00403310a;
interface
function dep_004013A0(M: LongWord; B: PChar; S: LongWord): LongWord; stdcall;
function dep_00401388: PChar; stdcall;
function dep_00403144(P: PChar; var Param: string): PChar;
function sub_00403310(Index: Integer): string;
implementation
function dep_004013A0(M: LongWord; B: PChar; S: LongWord): LongWord; stdcall; begin Result := 0; end;
function dep_00401388: PChar; stdcall; begin Result := nil; end;
function dep_00403144(P: PChar; var Param: string): PChar; begin Result := nil; end;
{$O+}
function sub_00403310(Index: Integer): string;
var
  P: PChar;
  Buffer: array[0..260] of Char;
begin
  while False and (@P = nil) do ;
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
