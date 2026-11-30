unit GB005EA648_V2;
interface
procedure FillDWord(var Dest; Count, Value: Integer); register;
implementation
procedure FillDWord(var Dest; Count, Value: Integer); register;
asm
  XCHG  EDX, ECX
  PUSH  EDI
  MOV   EDI, EAX
  MOV   EAX, EDX
  REP   STOSD
  POP   EDI
end;
end.
