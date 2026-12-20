unit IdBaseComponent;
{$I oc3.inc}

{ Compat: Indy 9 base component (see IdUDPBase). }

interface

uses Classes;

type
  TIdBaseComponent = class(TComponent)
  public
    function GetVersion: string;
    property Version: string read GetVersion;
  end;

implementation

function TIdBaseComponent.GetVersion: string;
begin
  Result := '9.0';
end;

end.
