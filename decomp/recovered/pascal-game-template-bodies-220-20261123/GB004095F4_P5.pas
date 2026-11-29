unit GB004095F4_P5;
{@KEY 004095F4} {@SYM LockMediumBlocks} {@NOTE BASM: FastMM4 LockMediumBlocks, hand-written spin lock (lock cmpxchg on ah, tail jump to its own entry, no frame)}
interface
var
  {FastMM4 MediumBlocksLocked: 1 while a thread owns the medium block pools}
  dep_008FD7E0: Boolean;
procedure dep_0040842C(dwMilliseconds: Cardinal); stdcall; {kernel32.Sleep}
procedure LockMediumBlocks;
implementation
const
  InitialSleepTime = 0;
  AdditionalSleepTime = 1;
procedure dep_0040842C(dwMilliseconds: Cardinal); begin end;
procedure LockMediumBlocks;
asm
@TryLock:
  {Attempt to lock the medium blocks: MediumBlocksLocked 0 -> 1 (ah = 1, al = 0)}
  mov eax, $100
  lock cmpxchg dep_008FD7E0, ah
  je @Done
  {Could not lock the medium blocks - give up the time slice and try again; ecx/edx are preserved}
  push ecx
  push edx
  push InitialSleepTime
  call dep_0040842C
  pop edx
  pop ecx
  {Try again}
  mov eax, $100
  lock cmpxchg dep_008FD7E0, ah
  je @Done
  {Still locked - sleep a little longer and start over}
  push ecx
  push edx
  push AdditionalSleepTime
  call dep_0040842C
  pop edx
  pop ecx
  jmp @TryLock
@Done:
end;
end.
