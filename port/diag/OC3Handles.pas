unit OC3Handles;

{$I oc3.inc}

{ OpenCossacks3 port: script handles of destroyed objects (port-only code, no counterpart in the original game).

  A script handle of a game object is its address. The only check is the class of the object found there
  (TXDMScript 0x706090), so a handle kept past the end of its object can name
    - the memory of a freed object. In the original (FastMM4, which keeps a freed small block as it was) the class is
      still there and the handle passes; in the port FPC's heap has put its list pointers over the class and the
      handle gives nil;
    - a new object of the same class in the same memory: the handle passes, in both programs, but the memory is
      reused in another order.
  A table of the live objects would not find the second case: the address is that of a live object.

  With HandleGuard a destroyed object leaves a tombstone: its memory is not given back to the heap at once but kept
  in a queue of HandleGuardLimit blocks, with the class TDestroyedObject and a note of what it was. A stale handle then
  gives nil, always: the class check needs no table and a valid handle costs nothing more. Off by default
  (Compatibility.HandleGuard), because the answers for stale handles differ from the original's.

  With HandleCheck (Diagnostics.HandleCheck, off by default; it includes the guard) every use of a stale handle is
  counted, and the session log names the object, the script and its line, and the routine; the counts are written
  by HandleReport at the exit. }

interface

uses
  SysUtils;

type
  { what is left of a destroyed object: at most as large as the smallest class that uses it }
  TDestroyedObject = class(TObject)
  public
    FTick: Cardinal;                      { GetTickCount at the end of the object }
    FNumber: Cardinal;                    { the destroyed objects are numbered }
    FUniqueID: Integer;
    FNote: string[23];                    { name, or the class }
  end;

var
  HandleGuard: Boolean = False;
  HandleCheck: Boolean = False;
  HandleGuardLimit: Integer = 65536;      { blocks kept: 448 bytes for a game object }
  HandleCalls: Int64 = 0;                 { handles turned into game objects while HandleCheck is on }

{ the end of FreeInstance of a guarded class (strings already released): True when the memory became a tombstone,
  False when the caller must give it back }
function HandleBury(Obj: TObject): Boolean;
{ HandleCheck only, at the start of Destroy: the name for the tombstone }
procedure HandleNote(AObj: TObject; const AName: string; UniqueID: Integer);
{ a handle that gave nil, or a reference the game is about to use: counted and logged when it is a tombstone.
  Caller: the address of the calling code }
function HandleIsStale(P: Pointer): Boolean;
procedure HandleStaleUse(P: Pointer; Caller: Pointer);
function HandleStaleUses: Integer;
function HandleBuried: Integer;           { blocks in the queue }
{ the counted uses, most frequent first }
function HandleReportText: string;
procedure HandleReport;
{ gives the kept blocks back and forgets the counts (tests) }
procedure HandleReset;

implementation

uses
  Windows, OC3Diag;

type
  TStaleSite = record
    Key: string;
    Count: Integer;
    Objects: Integer;                     { uses with another object than the use before }
    LastNumber: Cardinal;
    MinAge, MaxAge: Cardinal;             { ms since the end of the object }
    First: string;
  end;

  TPendingNote = record
    Obj: Pointer;
    Name: string[23];
    ID: Integer;
  end;

const
  cReportMs = 60000;                      { the counts go to the session log at most once a minute }

var
  Lock: TRTLCriticalSection;
  Queue: array of Pointer;                { ring }
  QueueHead, QueueCount: Integer;
  Total: Cardinal = 0;
  Uses_: Integer = 0;
  Sites: array of TStaleSite;
  Notes: array of TPendingNote;           { objects between HandleNote and their end (children end inside) }
  LastReport: Cardinal = 0;

function HandleBury(Obj: TObject): Boolean;
var
  T: TDestroyedObject;
  Old: Pointer;
  Name: ShortString;
  Limit, I: Integer;
begin
  Result := False;
  if not (HandleGuard or HandleCheck) or (Obj.InstanceSize < TDestroyedObject.InstanceSize) then
    Exit;
  Name := Obj.ClassName;
  Old := nil;
  EnterCriticalSection(Lock);
  try
    Limit := HandleGuardLimit;
    if Limit < 1 then
      Limit := 1;
    if Length(Queue) <> Limit then
    begin
      if QueueCount > 0 then
        Limit := Length(Queue)            { the size stays while blocks are kept }
      else
      begin
        SetLength(Queue, Limit);
        QueueHead := 0;
      end;
    end;
    if QueueCount = Limit then
    begin
      Old := Queue[QueueHead];
      QueueHead := (QueueHead + 1) mod Limit;
      Dec(QueueCount);
    end;
    PPointer(Obj)^ := Pointer(TDestroyedObject);
    T := TDestroyedObject(Pointer(Obj));
    Inc(Total);
    T.FTick := GetTickCount;
    T.FNumber := Total;
    T.FUniqueID := 0;
    T.FNote := Name;
    for I := High(Notes) downto 0 do
      if Notes[I].Obj = Pointer(Obj) then
      begin
        T.FUniqueID := Notes[I].ID;
        T.FNote := Notes[I].Name;
        Notes[I] := Notes[High(Notes)];
        SetLength(Notes, High(Notes));
        Break;
      end;
    Queue[(QueueHead + QueueCount) mod Limit] := Pointer(Obj);
    Inc(QueueCount);
  finally
    LeaveCriticalSection(Lock);
  end;
  if Old <> nil then
    FreeMem(Old);
  Result := True;
end;

procedure HandleNote(AObj: TObject; const AName: string; UniqueID: Integer);
begin
  EnterCriticalSection(Lock);
  SetLength(Notes, Length(Notes) + 1);
  with Notes[High(Notes)] do
  begin
    Obj := Pointer(AObj);
    Name := AName;
    ID := UniqueID;
  end;
  LeaveCriticalSection(Lock);
end;

function HandleIsStale(P: Pointer): Boolean;
begin
  Result := False;
  if P = nil then
    Exit;
  try
    Result := PPointer(P)^ = Pointer(TDestroyedObject);
  except
    { not an address: an invalid handle, not a stale one }
  end;
end;

procedure HandleStaleUse(P: Pointer; Caller: Pointer);
var
  T: TDestroyedObject;
  Key, S: string;
  Age: Cardinal;
  Top: TDiagScriptFrame;
  I: Integer;
begin
  if not HandleCheck or not HandleIsStale(P) then
    Exit;
  T := TDestroyedObject(P);
  Top := DiagScriptTraceTop;
  Age := GetTickCount - T.FTick;
  EnterCriticalSection(Lock);
  try
    Inc(Uses_);
    Key := IntToHex(PtrUInt(Caller), 8) + ' ' + IntToHex(PtrUInt(Top.Block), 8) + ' ' + IntToStr(Top.Line);
    I := High(Sites);
    while (I >= 0) and (Sites[I].Key <> Key) do
      Dec(I);
    if I < 0 then
    begin
      I := Length(Sites);
      if I >= 2000 then
        Exit;
      SetLength(Sites, I + 1);
      Sites[I].Key := Key;
      Sites[I].Count := 0;
      Sites[I].Objects := 0;
      Sites[I].LastNumber := 0;
      Sites[I].MinAge := Age;
      Sites[I].MaxAge := Age;
      S := DiagScriptTraceText(nil);
      Sites[I].First := DiagDescribeAddress(Caller, True) + sLineBreak + S;
      DiagSessionWrite('stale handle ' + IntToHex(PtrUInt(P), 8) + ': ' + T.FNote + ', uid ' +
        IntToStr(T.FUniqueID) + ', destroyed ' + IntToStr(Age) + ' ms ago; ' + Sites[I].First);
    end;
    with Sites[I] do
    begin
      Inc(Count);
      if T.FNumber <> LastNumber then
        Inc(Objects);
      LastNumber := T.FNumber;
      if Age < MinAge then MinAge := Age;
      if Age > MaxAge then MaxAge := Age;
    end;
  finally
    LeaveCriticalSection(Lock);
  end;
  if GetTickCount - LastReport > cReportMs then
  begin
    LastReport := GetTickCount;
    HandleReport;
  end;
end;

function HandleStaleUses: Integer;
begin
  Result := Uses_;
end;

function HandleBuried: Integer;
begin
  Result := QueueCount;
end;

function HandleReportText: string;
var
  I, J, Best: Integer;
  Done: array of Boolean;
begin
  EnterCriticalSection(Lock);
  try
    Result := 'stale handles: ' + IntToStr(Uses_) + ' uses at ' + IntToStr(Length(Sites)) + ' places, ' +
      IntToStr(HandleCalls) + ' handles used; ' + IntToStr(Total) + ' objects destroyed, ' + IntToStr(QueueCount) + ' kept' + sLineBreak;
    SetLength(Done, Length(Sites));
    for I := 0 to High(Done) do
      Done[I] := False;
    for I := 0 to High(Sites) do
    begin
      Best := -1;
      for J := 0 to High(Sites) do
        if not Done[J] and ((Best < 0) or (Sites[J].Count > Sites[Best].Count)) then
          Best := J;
      Done[Best] := True;
      with Sites[Best] do
        Result := Result + IntToStr(Count) + ' uses, ' + IntToStr(Objects) + ' objects, ' + IntToStr(MinAge) + '-' +
          IntToStr(MaxAge) + ' ms after the end: ' + First + sLineBreak;
    end;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

procedure HandleReport;
begin
  if HandleCheck then
    DiagSessionWrite(HandleReportText);
end;

procedure HandleReset;
var
  I: Integer;
begin
  EnterCriticalSection(Lock);
  try
    for I := 0 to QueueCount - 1 do
      FreeMem(Queue[(QueueHead + I) mod Length(Queue)]);
    SetLength(Queue, 0);
    QueueHead := 0;
    QueueCount := 0;
    SetLength(Sites, 0);
    SetLength(Notes, 0);
    Uses_ := 0;
    Total := 0;
    HandleCalls := 0;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

initialization
  InitCriticalSection(Lock);
end.
