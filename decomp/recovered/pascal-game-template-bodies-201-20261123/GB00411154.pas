unit GB00411154;
interface
uses SysUtils;
procedure RaiseAssertException(const E: Exception; const ErrorAddr, ErrorStack: Pointer);
implementation
procedure RaiseAssertException(const E: Exception; const ErrorAddr, ErrorStack: Pointer);
asm
        MOV     ESP,ECX
        MOV     [ESP],EDX
        MOV     EBP,[EBP]
        JMP     System.@RaiseExcept
end;
end.
