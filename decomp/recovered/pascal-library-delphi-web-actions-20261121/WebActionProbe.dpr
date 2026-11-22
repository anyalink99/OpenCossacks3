library WebActionProbe;

uses
  WSDLIntf in 'WSDLIntf.pas',
  StdActns in 'StdActns.pas',
  WinSock in 'WinSock.pas';

var
  Component: THintAction;
  Values: TWideStrings;
  Value: WideString;
  Socket: TSocket;
  Sockets: TFDSet;
  Index: Integer;

procedure RetainWebActionBodies;
begin
  Component := THintAction.Create(nil);
  Values := TWideStrings.Create;
  Value := Values[Index];
  Index := Values.IndexOf(Value);
  Values.Clear;
  FD_SET(Socket, Sockets);
end;

exports
  RetainWebActionBodies;

begin
end.
