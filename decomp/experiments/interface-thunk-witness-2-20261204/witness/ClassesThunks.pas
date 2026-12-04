unit ClassesThunks;

{ Interface thunk witness (interface-thunk-witness-2-20261204, owner decision V1): Classes.TInterfacedPersistent as
  declared by the stock Delphi 7.1 Classes.pas (parent TPersistent, FOwnerInterface, IInterface, the virtual
  QueryInterface that its thunk dispatches through the VMT, AfterConstruction), with _AddRef/_Release resolved to the
  dep_<VA> boundaries of the installed bodies the native thunks jump to (0x42588C, 0x4258AC). }

interface

uses Classes;

type
  TInterfacedPersistent = class(TPersistent, IInterface)
  private
    FOwnerInterface: IInterface;
  protected
    function IInterface._AddRef = dep_0042588C;
    function IInterface._Release = dep_004258AC;
    function dep_0042588C: Integer; stdcall;
    function dep_004258AC: Integer; stdcall;
  public
    function QueryInterface(const IID: TGUID; out Obj): HResult; virtual; stdcall;
    procedure AfterConstruction; override;
  end;

implementation

function TInterfacedPersistent.dep_0042588C: Integer; begin end;
function TInterfacedPersistent.dep_004258AC: Integer; begin end;
function TInterfacedPersistent.QueryInterface(const IID: TGUID; out Obj): HResult; begin end;
procedure TInterfacedPersistent.AfterConstruction; begin end;

end.
