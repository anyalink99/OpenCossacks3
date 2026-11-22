library WideCleanupProbe;

uses
  WSDLIntf in 'WSDLIntf.pas',
  WinSock in '..\pascal-library-delphi-web-actions-20261121\WinSock.pas';

var
  Values: TWideStrings;
  Sockets: TFDSet;

procedure RetainWideCleanupBodies;
begin
  Values := TWideStrings.Create;
  Values.Clear;
  Values.Free;
  FD_ZERO(Sockets);
end;

exports
  RetainWideCleanupBodies;

begin
end.
