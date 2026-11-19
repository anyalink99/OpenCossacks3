library VCLExceptionProbe;

uses
  Forms, SysUtils;

function KeepExceptionDispatch(ApplicationInstance: TApplication;
  Sender: TObject): TClass;
begin
  ApplicationInstance.HandleException(Sender);
  Result := EAbort;
end;

exports
  KeepExceptionDispatch;

begin
end.
