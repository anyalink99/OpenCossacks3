library ExitCallbackProbe;

uses
  SysUtils in 'SysUtils.pas';

var
  Handler: TProcedure;

procedure RetainExitCallbackBodies;
begin
  SysUtils.AddExitProc(Handler);
end;

exports
  RetainExitCallbackBodies;

begin
end.
