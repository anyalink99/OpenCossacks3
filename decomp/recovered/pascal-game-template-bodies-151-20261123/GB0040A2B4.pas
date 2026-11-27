unit GB0040A2B4;
interface
procedure dep_0040930C(AString: PChar; ABuffer: PChar);
procedure dep_004094A0(AText, ACaption: PChar);
function sub_0040A2B4(APointer: Pointer; ANewSize: Integer): Pointer;
implementation
const
  MaxDisplayMessageLength = 1024;
  InvalidOperationTitle = 'MM Operation after uninstall.';
  InvalidReallocMemMsg = 'FastMM has detected a ReallocMem call after FastMM was uninstalled.';
procedure dep_0040930C(AString: PChar; ABuffer: PChar); begin end;
procedure dep_004094A0(AText, ACaption: PChar); begin end;
function sub_0040A2B4(APointer: Pointer; ANewSize: Integer): Pointer;
var
  LMessage: array[0..MaxDisplayMessageLength - 1] of Char;
begin
  dep_0040930C(InvalidOperationTitle, LMessage);
  dep_004094A0(InvalidReallocMemMsg, LMessage);
  Result := nil;
end;
end.
