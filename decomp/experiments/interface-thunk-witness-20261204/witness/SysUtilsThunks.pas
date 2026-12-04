unit SysUtilsThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): SysUtils.TMultiReadExclusiveWriteSynchronizer
  as declared by the Delphi 7.1 SysUtils.pas (fields, parent, IReadWriteSync), with every IReadWriteSync method
  resolved to the dep_<VA> boundary of the installed body that the native thunk jumps to. QueryInterface/_AddRef/
  _Release are TInterfacedObject's bodies (inherited in SysUtils.pas); BeginRead is installed by a template round under
  a stub name, so the stock method symbol cannot bind it. }

interface

uses SysUtils;

type
  TMultiReadExclusiveWriteSynchronizer = class(TInterfacedObject, IReadWriteSync)
  private
    FSentinel: Integer;
    FReadSignal: THandle;
    FWriteSignal: THandle;
    FWaitRecycle: Cardinal;
    FWriteRecursionCount: Cardinal;
    tls: TThreadLocalCounter;
    FWriterID: Cardinal;
    FRevisionLevel: Cardinal;
  protected
    function IReadWriteSync.QueryInterface = dep_004076C8;
    function IReadWriteSync._AddRef = dep_004076F0;
    function IReadWriteSync._Release = dep_00407704;
    procedure IReadWriteSync.BeginRead = dep_00412A40;
    procedure IReadWriteSync.EndRead = dep_00412AB0;
    function IReadWriteSync.BeginWrite = dep_00412944;
    procedure IReadWriteSync.EndWrite = dep_004129F0;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
    procedure dep_00412A40;
    procedure dep_00412AB0;
    function dep_00412944: Boolean;
    procedure dep_004129F0;
  end;

implementation

function TMultiReadExclusiveWriteSynchronizer.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TMultiReadExclusiveWriteSynchronizer.dep_004076F0: Integer; begin end;
function TMultiReadExclusiveWriteSynchronizer.dep_00407704: Integer; begin end;
procedure TMultiReadExclusiveWriteSynchronizer.dep_00412A40; begin end;
procedure TMultiReadExclusiveWriteSynchronizer.dep_00412AB0; begin end;
function TMultiReadExclusiveWriteSynchronizer.dep_00412944: Boolean; begin end;
procedure TMultiReadExclusiveWriteSynchronizer.dep_004129F0; begin end;

end.
