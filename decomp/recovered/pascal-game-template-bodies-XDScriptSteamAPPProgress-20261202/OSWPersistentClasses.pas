unit OSWPersistentClasses;

{ GLScene PersistentClasses as linked into the game (TPersistentObject: VMT 0x89D150, size 8). Only the
  declaration is used by XDScriptSteamAPP; the methods stay native. }

interface

uses Classes;

type
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := HResult($80004002);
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
