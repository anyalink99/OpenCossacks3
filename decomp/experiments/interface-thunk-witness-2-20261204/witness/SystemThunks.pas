unit SystemThunks;

{ Interface thunk witness (interface-thunk-witness-2-20261204, owner decision V1): System.TInterfacedObject as declared
  by the accepted System.pas (pascal-system-source: parent, FRefCount, IInterface, the overrides), with the three
  IInterface methods resolved to the dep_<VA> boundaries of the installed bodies that the native thunks jump to (a
  template round installed them under the stub names QI, sub_004076F0 and _Release, so the System.pas method symbols
  cannot bind them). The layout of the native thunk block itself comes from the System witness compile. }

interface

type
  TInterfacedObject = class(TObject, IInterface)
  protected
    FRefCount: Integer;
    function IInterface.QueryInterface = dep_004076C8;
    function IInterface._AddRef = dep_004076F0;
    function IInterface._Release = dep_00407704;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;
    class function NewInstance: TObject; override;
    property RefCount: Integer read FRefCount;
  end;

implementation

function TInterfacedObject.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TInterfacedObject.dep_004076F0: Integer; begin end;
function TInterfacedObject.dep_00407704: Integer; begin end;
procedure TInterfacedObject.AfterConstruction; begin end;
procedure TInterfacedObject.BeforeDestruction; begin end;
class function TInterfacedObject.NewInstance: TObject; begin end;

end.
