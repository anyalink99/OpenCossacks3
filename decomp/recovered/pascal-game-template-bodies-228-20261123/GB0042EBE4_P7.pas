unit GB0042EBE4_P7;
interface
uses Classes;
type
  { Classes.TComponent: the IInterfaceComponentReference.GetComponent
    implementation (reached through the interface thunk at 00423301) }
  TComponent = class(TPersistent)
  public
    function IntfGetComponent: TComponent;
  end;
implementation

function TComponent.IntfGetComponent: TComponent;
begin
  Result := Self;
end;

end.
