unit GB004126C0;
interface
function InterlockedExchangeAdd(var A: Integer; B: Integer): Integer;
implementation
function InterlockedExchangeAdd(var A: Integer; B: Integer): Integer;
asm
        XCHG    EAX,EDX
  LOCK  XADD    [EDX],EAX
end;
end.
