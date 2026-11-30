{$H+,I-,R-,O+,W-}
unit GB00407704_VRV1;
interface
type
  TInterfacedObject = class(TObject, IInterface)
  protected
    FRefCount: Integer;
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  public
    procedure AfterConstruction; override;
    procedure BeforeDestruction; override;
    class function NewInstance: TObject; override;
    property RefCount: Integer read FRefCount;
  end;
function dep_00401430(var Addend: Integer): Integer; stdcall;
function dep_00401438(var Addend: Integer): Integer; stdcall;
procedure dep_00403064(errorCode: TRuntimeError);
implementation
function dep_00401430(var Addend: Integer): Integer; stdcall;
begin
end;
function dep_00401438(var Addend: Integer): Integer; stdcall;
begin
end;
procedure dep_00403064(errorCode: TRuntimeError);
begin
end;
procedure TInterfacedObject.AfterConstruction;
begin
// Release the constructor's implicit refcount
  dep_00401438(FRefCount);
end;

procedure TInterfacedObject.BeforeDestruction;
begin
  if RefCount <> 0 then
    dep_00403064(reInvalidPtr);
end;

// Set an implicit refcount so that refcounting
// during construction won't destroy the object.
class function TInterfacedObject.NewInstance: TObject;
begin
  Result := inherited NewInstance;
  TInterfacedObject(Result).FRefCount := 1;
end;

function TInterfacedObject.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := E_NOINTERFACE;
end;

function TInterfacedObject._AddRef: Integer;
begin
  Result := dep_00401430(FRefCount);
end;

function TInterfacedObject._Release: Integer;
begin
  Result := dep_00401438(FRefCount);
  if Result = 0 then
    Destroy;
end;
end.
