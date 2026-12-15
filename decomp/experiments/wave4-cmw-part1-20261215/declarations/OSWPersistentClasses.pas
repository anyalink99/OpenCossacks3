unit OSWPersistentClasses;

interface

uses
  Classes;

type
  IPersistentObject = interface(IInterface)
    ['{82E1D560-4B1E-4C12-9012-7A9C3F1D2E10}']
  end;

  PPointerObjectList = ^TPointerObjectList;
  TPointerObjectList = array[0..0] of TObject;

  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;

  TPersistentObjectList = class(TPersistentObject)
  protected
    FList: PPointerObjectList;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FReleaseStorageOnClear: Boolean;
  end;

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  Result := E_NOINTERFACE;
end;

function TPersistentObject._AddRef: Integer;
begin
  Result := -1;
end;

function TPersistentObject._Release: Integer;
begin
  Result := -1;
end;

end.
