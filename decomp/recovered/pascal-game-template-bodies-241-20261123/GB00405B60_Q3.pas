{$H+,I-,R-,O+,W-}
unit GB00405B60_Q3;
interface
procedure dep_00401428(const S: WideString); stdcall;
procedure _WStrArrayClr(var StrArray; Count: Integer);
implementation
procedure dep_00401428(const S: WideString); stdcall;
begin
end;
procedure _WStrArrayClr(var StrArray; Count: Integer);


asm
        PUSH    EBX
        PUSH    ESI
        MOV     EBX,EAX
        MOV     ESI,EDX
@@1:    MOV     EAX,[EBX]
        TEST    EAX,EAX
        JE      @@2
        MOV     DWORD PTR [EBX],0
        PUSH    EAX
        CALL    dep_00401428
@@2:    ADD     EBX,4
        DEC     ESI
        JNE     @@1
        POP     ESI
        POP     EBX
end;
end.
