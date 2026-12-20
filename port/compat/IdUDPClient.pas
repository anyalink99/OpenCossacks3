unit IdUDPClient;
{$I oc3.inc}

{ Compat: Indy 9 TIdUDPClient (see IdUDPBase). }

interface

uses Classes, IdUDPBase;

type
  TIdUDPClient = class(TIdUDPBase)
  protected
    FHost: string;
    FPort: Integer;
  public
    procedure Send(const AData: string); overload;
    procedure SendBuffer(var ABuffer; const AByteCount: Integer); overload;
  published
    property Host: string read FHost write FHost;
    property Port: Integer read FPort write FPort;
  end;

implementation

procedure TIdUDPClient.Send(const AData: string);
begin
  Send(Host, Port, AData);
end;

procedure TIdUDPClient.SendBuffer(var ABuffer; const AByteCount: Integer);
begin
  inherited SendBuffer(Host, Port, ABuffer, AByteCount);
end;

end.
