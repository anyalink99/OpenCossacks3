unit GB00607044_P3;

interface

uses Windows, SysUtils, ActiveX;

type
  EOleError = class(Exception);

  TC0060639C = class(EOleError)                             { EOleSysError }
  public
    constructor dep_00606500(const Message: string; ErrorCode: HResult;
      HelpContext: Integer);
  end;

  TC006063F8 = class(TC0060639C)                            { EOleException }
  public
    constructor dep_006065D0(const Message: string; ErrorCode: HResult;
      const Source, HelpFile: string; HelpContext: Integer);
  end;

procedure DispCallError(Status: Integer; var ExcepInfo: TExcepInfo;
  ErrorAddr: Pointer; FinalizeExcepInfo: Boolean);

implementation

constructor TC0060639C.dep_00606500(const Message: string; ErrorCode: HResult;
  HelpContext: Integer);
begin
end;

constructor TC006063F8.dep_006065D0(const Message: string; ErrorCode: HResult;
  const Source, HelpFile: string; HelpContext: Integer);
begin
end;

{ ComObj.DispCallError (Delphi 7 RTL) }
procedure DispCallError(Status: Integer; var ExcepInfo: TExcepInfo;
  ErrorAddr: Pointer; FinalizeExcepInfo: Boolean);
var
  E: Exception;
begin
  if Status = Integer(DISP_E_EXCEPTION) then
  begin
    with ExcepInfo do
      E := TC006063F8.dep_006065D0(bstrDescription, scode, bstrSource,
        bstrHelpFile, dwHelpContext);
    if FinalizeExcepInfo then
      Finalize(ExcepInfo);
  end else
    E := TC0060639C.dep_00606500('', Status, 0);
  if ErrorAddr <> nil then
    raise E at ErrorAddr
  else
    raise E;
end;

end.
