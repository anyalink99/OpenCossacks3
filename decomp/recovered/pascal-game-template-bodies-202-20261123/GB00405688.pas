unit GB00405688;
interface
procedure _LStrFromWStr(var Dest: AnsiString; const Source: WideString);
implementation
procedure _LStrFromWStr(var Dest: AnsiString; const Source: WideString);
asm
        { ->    EAX pointer to dest              }
        {       EDX pointer to WideString data   }

        XOR     ECX,ECX
        TEST    EDX,EDX
        JE      @@1
        MOV     ECX,[EDX-4]
        SHR     ECX,1
@@1:    JMP System.@LStrFromPWCharLen
end;
end.
