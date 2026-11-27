unit GB0040A1A0;
interface
function sub_0040A1A0(ASize: Integer): Pointer;
implementation
const
  InvalidOperationTitle = 'MM Operation after uninstall.';
  InvalidGetMemMsg = 'FastMM has detected a GetMem call after FastMM was uninstalled.';
function dep_0040930C(AString, ABuffer: PAnsiChar): PAnsiChar; begin Result := nil; end;
procedure dep_004094A0(AText, ACaption: PAnsiChar); begin end;
function sub_0040A1A0(ASize: Integer): Pointer;
var
  LErrorMessageTitle: array[0..1023] of AnsiChar;
begin
  dep_0040930C(InvalidOperationTitle, LErrorMessageTitle);
  dep_004094A0(InvalidGetMemMsg, LErrorMessageTitle);
  Result := nil;
end;
end.
