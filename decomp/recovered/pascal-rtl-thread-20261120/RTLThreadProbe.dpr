library RTLThreadProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas',
  TypInfo in '..\pascal-fast-rtl-123\TypInfo.pas',
  Classes in '..\pascal-fast-rtl-123\Classes.pas';

type
  TThreadAccess = class(TThread);

function KeepThreadPriority(Thread: TThread): TThreadPriority;
begin
  Result := Thread.Priority;
end;

procedure KeepThreadSynchronize(Thread: TThread; Method: TThreadMethod);
begin
  TThreadAccess(Thread).Synchronize(Method);
end;

exports KeepThreadPriority, KeepThreadSynchronize;

begin
end.
