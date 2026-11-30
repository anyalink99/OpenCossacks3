{$H+,I-,R-,O+,W-}
unit GB00402AB0_VRV1;
interface
type
  DWORD = Integer;
  TRTLCriticalSection = packed record
    DebugInfo: Pointer;
    LockCount: Longint;
    RecursionCount: Longint;
    OwningThread: Integer;
    LockSemaphore: Integer;
    Reserved: DWORD;
  end;
  PUsed = ^TUsed;
  TUsed = packed record
    sizeFlags: Integer;
  end;
const
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cFillerFlag   = Integer($80000000);
  cFlags        = cThisUsedFlag or cPrevFreeFlag or cFillerFlag;
var
  dep_008FD04D: Boolean;
  dep_008FD5C4: Boolean;
  dep_008FD5CC: TRTLCriticalSection;
procedure dep_004014AC(var lpCriticalSection: TRTLCriticalSection); stdcall;
procedure dep_004014B4(var lpCriticalSection: TRTLCriticalSection); stdcall;
function dep_00401CCC: Boolean;
function dep_00402528(size: Integer): Pointer;
function dep_004026D4(p: Pointer): Integer;
function dep_004028AC(p: Pointer; newSize: Integer): Boolean;
function SysReallocMem(p: Pointer; size: Integer): Pointer;
implementation
procedure dep_004014AC(var lpCriticalSection: TRTLCriticalSection); stdcall;
begin
end;
procedure dep_004014B4(var lpCriticalSection: TRTLCriticalSection); stdcall;
begin
end;
function dep_00401CCC: Boolean;
begin
end;
function dep_00402528(size: Integer): Pointer;
begin
end;
function dep_004026D4(p: Pointer): Integer;
begin
end;
function dep_004028AC(p: Pointer; newSize: Integer): Boolean;
begin
end;
function SysReallocMem(p: Pointer; size: Integer): Pointer;
// Resize memory block.
var
  n: Pointer; oldSize: Integer;
begin

  if not dep_008FD5C4 and not dep_00401CCC then begin
    result := nil;
    exit;
  end;

  try
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);

    if dep_004028AC(p, size) then
      result := p
    else begin
      n := dep_00402528(size);
      oldSize := (PUsed(PChar(p)-sizeof(PUsed)).sizeFlags and not cFlags) - sizeof(TUsed);
      if oldSize > size then
        oldSize := size;
      if n <> nil then begin
        Move(p^, n^, oldSize);
        dep_004026D4(p);
      end;
      result := n;
    end;
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;

end;
end.
