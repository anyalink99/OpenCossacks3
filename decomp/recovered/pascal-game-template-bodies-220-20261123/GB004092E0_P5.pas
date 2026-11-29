unit GB004092E0_P5;
{@KEY 004092E0} {@SYM LockCmpxchg} {@NOTE BASM: FastMM4 LockCmpxchg, a hand-written lock cmpxchg helper with no Delphi prologue/epilogue}
interface
function LockCmpxchg(CompareVal, NewVal: Byte; AAddress: PByte): Byte;
implementation
function LockCmpxchg(CompareVal, NewVal: Byte; AAddress: PByte): Byte;
asm
  {On entry: al = CompareVal, dl = NewVal, ecx = AAddress.
   Atomically store NewVal if AAddress^ = CompareVal; al returns the old value}
  lock cmpxchg [ecx], dl
end;
end.
