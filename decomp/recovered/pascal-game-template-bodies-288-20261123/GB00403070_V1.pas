{$H+,I-,R-,O+,W-}
unit GB00403070_V1;
interface
threadvar
  dep_0090D004: Integer;
procedure dep_00403064(errorCode: Byte);
procedure       __IOTest;
implementation
procedure dep_00403064(errorCode: Byte);
begin
end;

procedure       __IOTest;
asm
        PUSH    EAX
        PUSH    EDX
        PUSH    ECX
        CALL    SysInit.@GetTLS
        CMP     [EAX].dep_0090D004,0
        POP     ECX
        POP     EDX
        POP     EAX
        JNE     @error
        RET
@error:
        XOR     EAX,EAX
        JMP     dep_00403064
end;
end.
