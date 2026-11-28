unit GB00406EEC;
interface
type
  TMemInfo = packed record
    BaseAddress: Pointer;
    AllocationBase: Pointer;
    AllocationProtect: Longint;
    RegionSize: Longint;
    State: Longint;
    Protect: Longint;
    Type_9 : Longint;
  end;
function dep_00401410(lpAddress: Pointer; var lpBuffer: TMemInfo; dwLength: Longint): Longint; stdcall;
function FindHInstance(Address: Pointer): LongWord;
implementation
function dep_00401410(lpAddress: Pointer; var lpBuffer: TMemInfo; dwLength: Longint): Longint; stdcall; begin Result := 0; end;
function FindHInstance(Address: Pointer): LongWord;
var
  MemInfo: TMemInfo;
begin
  dep_00401410(Address, MemInfo, SizeOf(MemInfo));
  if MemInfo.State = $1000{MEM_COMMIT} then
    Result := LongWord(MemInfo.AllocationBase)
  else
    Result := 0;
end;
end.
