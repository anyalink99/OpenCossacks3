unit GB004126B8_V1;
interface
function InterlockedExchange(var A: Integer; B: Integer): Integer;
implementation
function InterlockedExchange(var A: Integer; B: Integer): Integer;
asm
        XCHG    [EAX],EDX
        MOV     EAX,EDX
end;
end.
