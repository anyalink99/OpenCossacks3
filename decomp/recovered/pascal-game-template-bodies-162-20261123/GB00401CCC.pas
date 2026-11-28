unit GB00401CCC;
interface
type
  TRTLCriticalSection = packed record
    DebugInfo: Pointer;
    LockCount: Longint;
    RecursionCount: Longint;
    OwningThread: Integer;
    LockSemaphore: Integer;
    Reserved: Cardinal;
  end;
  PBlockDesc = ^TBlockDesc;
  TBlockDesc = packed record
    next: PBlockDesc;
    prev: PBlockDesc;
    addr: PChar;
    size: Integer;
  end;
  PFree = ^TFree;
  TFree = packed record
    prev: PFree;
    next: PFree;
    size: Integer;
  end;
  TSmallTab = array [3 .. 1024] of PFree;
var
  dep_008FD04D: Boolean;
  dep_008FD5CC: TRTLCriticalSection;
  dep_008FD5EC: TBlockDesc;
  dep_008FD5FC: TBlockDesc;
  dep_008FD628: TBlockDesc;
  dep_008FD624: ^TSmallTab;
  dep_008FD60C: TFree;
  dep_008FD618: PFree;
  dep_008FD5C4: Boolean;
procedure dep_004014A4(var lpCriticalSection: TRTLCriticalSection); stdcall;
procedure dep_004014AC(var lpCriticalSection: TRTLCriticalSection); stdcall;
procedure dep_004014B4(var lpCriticalSection: TRTLCriticalSection); stdcall;
function dep_00401484(flags, size: Integer): Pointer; stdcall;
procedure dep_00401548(bd: PBlockDesc);
function InitAllocator: Boolean;
implementation
procedure dep_004014A4(var lpCriticalSection: TRTLCriticalSection); stdcall; begin end;
procedure dep_004014AC(var lpCriticalSection: TRTLCriticalSection); stdcall; begin end;
procedure dep_004014B4(var lpCriticalSection: TRTLCriticalSection); stdcall; begin end;
function dep_00401484(flags, size: Integer): Pointer; stdcall; begin Result := nil; end;
procedure dep_00401548(bd: PBlockDesc); begin end;
function InitAllocator: Boolean;
var
  i: Integer;
  a: PFree;
begin
  while False and (@a = nil) do ;
  try
    dep_004014A4(dep_008FD5CC);
    if dep_008FD04D then dep_004014AC(dep_008FD5CC);
    dep_00401548(@dep_008FD5EC);
    dep_00401548(@dep_008FD5FC);
    dep_00401548(@dep_008FD628);
    dep_008FD624 := dep_00401484(0, sizeof(dep_008FD624^));
    if dep_008FD624 <> nil then begin
      for i:= low(dep_008FD624^) to high(dep_008FD624^) do
        dep_008FD624[i] := nil;
      a := @dep_008FD60C;
      a.next := a;
      a.prev := a;
      dep_008FD618 := a;
      dep_008FD5C4 := True;
    end;
  finally
    if dep_008FD04D then dep_004014B4(dep_008FD5CC);
  end;
  result := dep_008FD5C4;
end;
end.
