unit ClassesThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): Classes.TStreamAdapter as declared by
  the Delphi 7 Classes.pas (fields, parent, IStream, the eleven virtual stdcall IStream methods in declaration order,
  which the native thunks dispatch through VMT slots 0..$28), with the static IUnknown methods resolved to the dep_<VA>
  boundaries of TInterfacedObject's installed bodies. }

interface

uses ActiveX, Classes;

type
  TStreamAdapter = class(TInterfacedObject, IStream)
  private
    FStream: TStream;
    FOwnership: TStreamOwnership;
  protected
    function IStream.QueryInterface = dep_004076C8;
    function IStream._AddRef = dep_004076F0;
    function IStream._Release = dep_00407704;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
  public
    function Read(pv: Pointer; cb: Longint;
      pcbRead: PLongint): HResult; virtual; stdcall;
    function Write(pv: Pointer; cb: Longint;
      pcbWritten: PLongint): HResult; virtual; stdcall;
    function Seek(dlibMove: Largeint; dwOrigin: Longint;
      out libNewPosition: Largeint): HResult; virtual; stdcall;
    function SetSize(libNewSize: Largeint): HResult; virtual; stdcall;
    function CopyTo(stm: IStream; cb: Largeint; out cbRead: Largeint;
      out cbWritten: Largeint): HResult; virtual; stdcall;
    function Commit(grfCommitFlags: Longint): HResult; virtual; stdcall;
    function Revert: HResult; virtual; stdcall;
    function LockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall;
    function UnlockRegion(libOffset: Largeint; cb: Largeint;
      dwLockType: Longint): HResult; virtual; stdcall;
    function Stat(out statstg: TStatStg;
      grfStatFlag: Longint): HResult; virtual; stdcall;
    function Clone(out stm: IStream): HResult; virtual; stdcall;
  end;

implementation

function TStreamAdapter.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TStreamAdapter.dep_004076F0: Integer; begin end;
function TStreamAdapter.dep_00407704: Integer; begin end;
function TStreamAdapter.Read(pv: Pointer; cb: Longint; pcbRead: PLongint): HResult; begin end;
function TStreamAdapter.Write(pv: Pointer; cb: Longint; pcbWritten: PLongint): HResult; begin end;
function TStreamAdapter.Seek(dlibMove: Largeint; dwOrigin: Longint; out libNewPosition: Largeint): HResult; begin end;
function TStreamAdapter.SetSize(libNewSize: Largeint): HResult; begin end;
function TStreamAdapter.CopyTo(stm: IStream; cb: Largeint; out cbRead: Largeint; out cbWritten: Largeint): HResult; begin end;
function TStreamAdapter.Commit(grfCommitFlags: Longint): HResult; begin end;
function TStreamAdapter.Revert: HResult; begin end;
function TStreamAdapter.LockRegion(libOffset: Largeint; cb: Largeint; dwLockType: Longint): HResult; begin end;
function TStreamAdapter.UnlockRegion(libOffset: Largeint; cb: Largeint; dwLockType: Longint): HResult; begin end;
function TStreamAdapter.Stat(out statstg: TStatStg; grfStatFlag: Longint): HResult; begin end;
function TStreamAdapter.Clone(out stm: IStream): HResult; begin end;

end.
