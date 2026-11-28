unit GB004055E8;
interface
procedure _LStrFromChar(var Dest: AnsiString; Source: AnsiChar);
implementation
procedure _LStrFromChar(var Dest: AnsiString; Source: AnsiChar);
asm
    PUSH    EDX
    MOV     EDX,ESP
    MOV     ECX,1
    CALL System.@LStrFromPCharLen
    POP     EDX
end;
end.
