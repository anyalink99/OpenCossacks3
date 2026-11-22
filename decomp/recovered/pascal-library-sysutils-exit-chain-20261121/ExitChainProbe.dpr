library ExitChainProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas';

var
  Handler: TProcedure;
  MessageText: string;
  ContextId: Integer;
  ErrorObject: Exception;

procedure RetainExitChain;
begin
  SysUtils.AddExitProc(Handler);
  ErrorObject := Exception.CreateHelp(MessageText, ContextId);
end;

exports
  RetainExitChain;

begin
end.
