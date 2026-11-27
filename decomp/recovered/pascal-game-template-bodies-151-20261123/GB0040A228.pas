unit GB0040A228;
interface
procedure dep_0040930C(AString: PChar; ABuffer: PChar);
procedure dep_004094A0(AText, ACaption: PChar);
function sub_0040A228(APointer: Pointer): Integer;
implementation
const
  MaxDisplayMessageLength = 1024;
  InvalidOperationTitle = 'MM Operation after uninstall.';
  InvalidFreeMemMsg = 'FastMM has detected a FreeMem call after FastMM was uninstalled.';
procedure dep_0040930C(AString: PChar; ABuffer: PChar); begin end;
procedure dep_004094A0(AText, ACaption: PChar); begin end;
function sub_0040A228(APointer: Pointer): Integer;
var
  LMessage: array[0..MaxDisplayMessageLength - 1] of Char;
begin
  dep_0040930C(InvalidOperationTitle, LMessage);
  dep_004094A0(InvalidFreeMemMsg, LMessage);
  Result := -1;
end;
end.
