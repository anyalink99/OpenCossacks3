unit GB004126AC;
interface
function InterlockedDecrement(var I: Integer): Integer;
implementation
function InterlockedDecrement(var I: Integer): Integer;
asm
        MOV     EDX,-1
        XCHG    EAX,EDX
  LOCK  XADD    [EDX],EAX
        DEC     EAX
end;
end.
