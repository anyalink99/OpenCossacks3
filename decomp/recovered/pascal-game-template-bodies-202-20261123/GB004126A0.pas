unit GB004126A0;
interface
function InterlockedIncrement(var I: Integer): Integer;
implementation
function InterlockedIncrement(var I: Integer): Integer;
asm
        MOV     EDX,1
        XCHG    EAX,EDX
  LOCK  XADD    [EDX],EAX
        INC     EAX
end;
end.
