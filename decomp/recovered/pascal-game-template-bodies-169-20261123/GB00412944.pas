unit GB00412944;
interface
type
  PThreadInfo = ^TThreadInfo;
  TThreadInfo = record
    Next: PThreadInfo;
    ThreadID: Cardinal;
    Active: Integer;
    RecursionCount: Cardinal;
  end;
  TThreadLocalCounter = class(TObject)
    procedure dep_0041274C(var Thread: PThreadInfo);
  end;
  TMultiReadExclusiveWriteSynchronizer = class(TObject)
    Pad0: array[0..7] of Byte;
    FSentinel: Integer;
    FReadSignal: LongWord;
    FWriteSignal: LongWord;
    FWaitRecycle: Cardinal;
    FWriteRecursionCount: Cardinal;
    tls: TThreadLocalCounter;
    FWriterID: Cardinal;
    FRevisionLevel: Cardinal;
    procedure dep_00412900;
    procedure dep_00412934;
    function BeginWrite: Boolean;
  end;
function dep_00408244: LongWord; stdcall;
function dep_004126A0(var I: Integer): Integer;
function dep_004126AC(var I: Integer): Integer;
function dep_004126C0(var A: Integer; B: Integer): Integer;
implementation
procedure TThreadLocalCounter.dep_0041274C(var Thread: PThreadInfo); begin end;
procedure TMultiReadExclusiveWriteSynchronizer.dep_00412900; begin end;
procedure TMultiReadExclusiveWriteSynchronizer.dep_00412934; begin end;
function dep_00408244: LongWord; stdcall; begin Result := 0; end;
function dep_004126A0(var I: Integer): Integer; begin Result := 0; end;
function dep_004126AC(var I: Integer): Integer; begin Result := 0; end;
function dep_004126C0(var A: Integer; B: Integer): Integer; begin Result := 0; end;
function TMultiReadExclusiveWriteSynchronizer.BeginWrite: Boolean;
var
  Thread: PThreadInfo;
  HasReadLock: Boolean;
  ThreadID: Cardinal;
  Test: Integer;
  OldRevisionLevel: Cardinal;
  D: Integer;
begin
  while False and (@OldRevisionLevel = nil) do ;
  Result := True;
  ThreadID := dep_00408244;
  if FWriterID <> ThreadID then
  begin
    dep_00412900;
    OldRevisionLevel := FRevisionLevel;
    tls.dep_0041274C(Thread);
    HasReadLock := Thread.RecursionCount > 0;
    if HasReadLock then
      dep_004126A0(FSentinel);

    while dep_004126C0(FSentinel, -$FFFF) <> $FFFF do
    begin
      D := Test;
      Test := dep_004126C0(FSentinel, $FFFF);
      if 0 <> Test then
        dep_00412934;

    end;
    dep_00412900;
    if HasReadLock then
      dep_004126AC(FSentinel);
    FWriterID := ThreadID;
    Result := Integer(OldRevisionLevel) = (dep_004126A0(Integer(FRevisionLevel)) - 1);
  end;
  Inc(FWriteRecursionCount);
end;
end.
