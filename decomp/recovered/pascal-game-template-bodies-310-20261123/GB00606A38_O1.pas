unit GB00606A38_O1;
interface
uses Windows, ActiveX, ComObj;
function dep_00421BC8(dwReserved: Longint; out errinfo: IErrorInfo): HResult; stdcall;
procedure SafeCallError(ErrorCode: Integer; ErrorAddr: Pointer);
implementation
function dep_00421BC8(dwReserved: Longint; out errinfo: IErrorInfo): HResult; stdcall;
begin
  Result := 0;
end;
procedure SafeCallError(ErrorCode: Integer; ErrorAddr: Pointer);
var
  ErrorInfo: IErrorInfo;
  Source, Description, HelpFile: WideString;
  HelpContext: Longint;
begin
  HelpContext := 0;
  if dep_00421BC8(0, ErrorInfo) = S_OK then
  begin
    ErrorInfo.GetSource(Source);
    ErrorInfo.GetDescription(Description);
    ErrorInfo.GetHelpFile(HelpFile);
    ErrorInfo.GetHelpContext(HelpContext);
  end;
  raise EOleException.Create(Description, ErrorCode, Source,
    HelpFile, HelpContext) at ErrorAddr;
end;
end.
