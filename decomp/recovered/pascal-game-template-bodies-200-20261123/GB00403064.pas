unit GB00403064;
interface
procedure dep_00403018;
procedure Error(errorCode: TRuntimeError);
implementation
procedure dep_00403018;
begin
end;
procedure Error(errorCode: TRuntimeError);
asm
        AND     EAX,127
        MOV     EDX,[ESP]
        JMP     dep_00403018
end;
end.
