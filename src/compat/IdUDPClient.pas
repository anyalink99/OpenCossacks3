{$MODE DELPHI}
{$H+}
unit IdUDPClient;

{ Win64 FPC compatibility implementation of Indy 9 IdUDPClient backed by WinSock2. }

interface

uses
  SysUtils, Classes, IdUDPBase, IdSocketHandle;

type
  TIdUDPClient = class(TIdUDPBase)
  public
    procedure Send(const AData: string); overload;
    procedure SendBuffer(var ABuffer; const AByteCount: Integer); overload;
    property Active;
    property Host;
    property Port;
    property ReceiveTimeout;
    property BroadcastEnabled;
    property BufferSize;
  end;

implementation

{ TIdUDPClient }

procedure TIdUDPClient.Send(const AData: string);
begin
  inherited Send(Host, Port, AData);
end;

procedure TIdUDPClient.SendBuffer(var ABuffer; const AByteCount: Integer);
begin
  inherited SendBuffer(Host, Port, ABuffer, AByteCount);
end;

end.
