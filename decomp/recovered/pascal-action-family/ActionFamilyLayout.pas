unit ActionFamilyLayout;
interface
uses Classes;
{$M+}
type
  TActionView = class(TBasicAction)
  public
    function ClientsOffset: Integer; virtual;
  published
    property ActionComponent;
    property OnChange;
    property OnExecute;
    property OnUpdate;
  end;
  TLinkView = class(TBasicActionLink)
  public
    function ActionOffset: Integer; virtual;
  published
    property Action;
    property OnChange;
  end;
{$M-}
implementation
function TActionView.ClientsOffset: Integer;
begin Result:=Integer(@FClients)-Integer(Self); end;
function TLinkView.ActionOffset: Integer;
begin Result:=Integer(@FAction)-Integer(Self); end;
end.
