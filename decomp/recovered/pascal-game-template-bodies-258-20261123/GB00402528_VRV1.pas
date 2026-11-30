{$H+,I-,R-,O+,W-}
unit GB00402528_VRV1;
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
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
  PUsed = ^TUsed;
  TUsed = packed record
    sizeFlags: Integer;
  end;
const
  cAlign        = 4;
  cThisUsedFlag = 2;
  cPrevFreeFlag = 1;
  cSmallSize    = 4*1024;
type
  TSmallTab    = array [sizeof(TFree) div cAlign .. cSmallSize div cAlign] of PFree;
var
  dep_008FD04D: Boolean;
  dep_008FD5B4: Integer;
  dep_008FD5B8: Integer;
  dep_008FD5C4: Boolean;
  dep_008FD5CC: TRTLCriticalSection;
  dep_008FD61C: Integer;
  dep_008FD620: PChar;
  dep_008FD624: ^TSmallTab;
procedure dep_004014AC(var lpCriticalSection: TRTLCriticalSection); stdcall;
procedure dep_004014B4(var lpCriticalSection: TRTLCriticalSection); stdcall;
function dep_00401CCC: Boolean;
function dep_004023E0(size: Integer): Pointer;
function SysGetMem(size: Integer): Pointer;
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
function dep_004023E0(size: Integer): Pointer;
begin
end;
function SysGetMem(size: Integer): Pointer;
// Allocate memory block.
var
  f, prev, next: PFree;
  u: PUsed;
begin

  if (not dep_008FD5C4 and not dep_00401CCC) or
    (size > (High(size) - (sizeof(TUsed) + (cAlign-1)))) then
  begin
    result := nil;
    exit;
  end;


  try
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);

    Inc(size, sizeof(TUsed) + (cAlign-1));
    size := size and not (cAlign-1);
    if size < sizeof(TFree) then
      size := sizeof(TFree);

    if size <= cSmallSize then begin
      f := dep_008FD624[size div cAlign];
      if f <> nil then begin
        u := PUsed(PChar(f) + size);
        u.sizeFlags := u.sizeFlags and not cPrevFreeFlag;
        next := f.next;
        if next = f then
          dep_008FD624[size div cAlign] := nil
        else begin
          dep_008FD624[size div cAlign] := next;
          prev := f.prev;
          prev.next := next;
          next.prev := prev;
        end;
        u := PUsed(f);
        u.sizeFlags := f.size or cThisUsedFlag;
        result := PChar(u) + sizeof(TUsed);
        Inc(dep_008FD5B4);
        Inc(dep_008FD5B8,size - sizeof(TUsed));
        exit;
      end;
    end;

    if size <= dep_008FD61C then begin
      Dec(dep_008FD61C, size);
      if dep_008FD61C < sizeof(TFree) then begin
        Inc(size, dep_008FD61C);
        dep_008FD61C := 0;
      end;
      u := PUsed(dep_008FD620);
      Inc(dep_008FD620, size);
      u.sizeFlags := size or cThisUsedFlag;
      result := PChar(u) + sizeof(TUsed);
      Inc(dep_008FD5B4);
      Inc(dep_008FD5B8,size - sizeof(TUsed));
      exit;
    end;

    result := dep_004023E0(size);

  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;

end;
end.
