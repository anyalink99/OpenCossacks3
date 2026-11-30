unit GCOSWPersistentClasses_IDX1p;
interface
uses Classes;
type
TPointerObjectList = array [0..MaxInt shr 3] of TObject;
PPointerObjectList = ^TPointerObjectList;
TPersistentObject = class(TPersistent, IInterface)
protected
  function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
  function _AddRef: Integer; stdcall;
  function _Release: Integer; stdcall;
end;
TPersistentObjectList = class(TPersistentObject)
private
  FList: PPointerObjectList;
  FCount: Integer;
  FCapacity: Integer;
  FGrowthDelta: Integer;
  FOwnsItems: Boolean;
protected
  procedure Error; virtual;
  function Get(Index: Integer): TObject;
public
  property Items[Index: Integer]: TObject read Get; default;
  property Count: Integer read FCount;
end;
implementation
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
procedure TPersistentObjectList.Error; begin end;
function TPersistentObjectList.Get(Index: Integer): TObject; begin Result := FList^[Index]; end;
end.
