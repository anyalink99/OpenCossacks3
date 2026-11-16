unit CaptureCore;
{ Internal bounded-copy backend. NOT a VEH adapter or the complete G0 DLL API.
  Descriptor, source buffers and destination buffers must already be readable /
  writable owned snapshots. Pointer fault isolation belongs to the adapter.
  Configure/stop require quiescent producers. Never call these from DllMain. }
interface
uses Windows, DiagnosticsABI;
const
  CoreSlots = 16;
  CoreContextBytes = 4096;
  CoreStackBytes = 4096;
type
  TCaptureSlot = record
    Header: TC3DiagCaptureV1;
    Context: array[0..CoreContextBytes-1] of Byte;
    Stack: array[0..CoreStackBytes-1] of Byte;
  end;
function CoreConfigure(Slots, ContextLimit, StackLimit: LongWord): LongWord; stdcall;
function CoreCapture(Data: PC3DiagCaptureV1): LongWord; stdcall;
function CoreDrain(Destination: Pointer; Capacity: LongWord; var Written: LongWord): LongWord; stdcall;
function CoreStop: LongWord; stdcall;
function CoreDropped: LongWord; stdcall;
implementation
var
  Ring: array[0..CoreSlots-1] of TCaptureSlot;
  Busy, Dropped: Integer;
  Ready: Boolean;
  SlotLimit, ContextBytes, StackBytes, Head, Tail, Count: LongWord;

function Acquire: Boolean;
begin
  { Delphi 7 declares the 32-bit operation with Pointer var parameters. }
  Result := InterlockedCompareExchange(PPointer(@Busy)^,Pointer(1),nil)=nil;
end;

procedure Release;
begin
  InterlockedExchange(Busy,0);
end;

function CoreConfigure(Slots, ContextLimit, StackLimit: LongWord): LongWord;
begin
  Result := C3DiagInvalid;
  if (Slots=0) or (Slots>CoreSlots) or (ContextLimit>CoreContextBytes) or
     (StackLimit>CoreStackBytes) then Exit;
  Result := C3DiagFull;
  if not Acquire then Exit;
  if Ready then begin Release; Result := C3DiagNotReady; Exit end;
  FillChar(Ring,SizeOf(Ring),0);
  SlotLimit := Slots; ContextBytes := ContextLimit; StackBytes := StackLimit;
  Head := 0; Tail := 0; Count := 0; Dropped := 0; Ready := True;
  Release;
  Result := C3DiagOK;
end;

function CoreCapture(Data: PC3DiagCaptureV1): LongWord;
var I: LongWord; H: TC3DiagCaptureV1;
begin
  Result := C3DiagNotReady;
  if not Ready then Exit;
  Result := C3DiagFull;
  if not Acquire then begin InterlockedIncrement(Dropped); Exit end;
  if Count=SlotLimit then begin
    InterlockedIncrement(Dropped); Release; Exit;
  end;
  Result := C3DiagInvalid;
  if Data=nil then begin Release; Exit end;
  H := Data^;
  if (H.Size<>SizeOf(TC3DiagCaptureV1)) or (H.Version<>C3DiagVersion) or
     (H.ParameterCount>15) or (H.ContextSize>ContextBytes) or (H.StackSize>StackBytes) or
     ((H.ContextSize<>0) and (H.ContextData=nil)) or
     ((H.StackSize<>0) and (H.StackData=nil)) or
     (Int64(H.StackAddress)+Int64(H.StackSize)>Int64($100000000)) then begin
    Release; Exit;
  end;
  { No JSON, managed strings, allocation, file I/O, waiting loop or UI here.
    A failed pointer read is outside this internal API's validity precondition. }
  if H.ContextSize<>0 then Move(H.ContextData^,Ring[Head].Context[0],H.ContextSize);
  if H.StackSize<>0 then Move(H.StackData^,Ring[Head].Stack[0],H.StackSize);
  H.ContextData := nil; H.StackData := nil;
  I := H.ParameterCount;
  while I<15 do begin H.Parameters[I] := 0; Inc(I) end;
  Ring[Head].Header := H;
  Inc(Head); if Head=SlotLimit then Head := 0;
  Inc(Count);
  Release;
  Result := C3DiagOK;
end;

function CoreDrain(Destination: Pointer; Capacity: LongWord; var Written: LongWord): LongWord;
var Required: LongWord; P: PByte;
begin
  Written := 0;
  Result := C3DiagNotReady;
  if not Ready then Exit;
  Result := C3DiagFull;
  if not Acquire then Exit;
  if Count=0 then begin Release; Result := C3DiagNotReady; Exit end;
  Required := SizeOf(TC3DiagCaptureV1)+Ring[Tail].Header.ContextSize+Ring[Tail].Header.StackSize;
  Written := Required;
  if (Destination=nil) or (Capacity<Required) then begin Release; Result := C3DiagInvalid; Exit end;
  P := Destination;
  Move(Ring[Tail].Header,P^,SizeOf(TC3DiagCaptureV1)); Inc(P,SizeOf(TC3DiagCaptureV1));
  Move(Ring[Tail].Context[0],P^,Ring[Tail].Header.ContextSize); Inc(P,Ring[Tail].Header.ContextSize);
  Move(Ring[Tail].Stack[0],P^,Ring[Tail].Header.StackSize);
  Inc(Tail); if Tail=SlotLimit then Tail := 0;
  Dec(Count);
  Release;
  Result := C3DiagOK;
end;

function CoreStop: LongWord;
begin
  Result := C3DiagFull;
  if not Acquire then Exit;
  if Count<>0 then begin Release; Exit end;
  Ready := False;
  Release;
  Result := C3DiagOK;
end;

function CoreDropped: LongWord;
begin
  Result := LongWord(InterlockedCompareExchange(PPointer(@Dropped)^,nil,nil));
end;
end.
