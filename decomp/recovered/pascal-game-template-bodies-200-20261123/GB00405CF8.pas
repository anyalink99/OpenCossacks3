unit GB00405CF8;
interface
procedure _WStrFromLStr(var Dest: WideString; const Source: AnsiString);
implementation
procedure _WStrFromLStr(var Dest: WideString; const Source: AnsiString);
asm
        XOR     ECX,ECX
        TEST    EDX,EDX
        JE      @@1
        MOV     ECX,[EDX-4]
@@1:    JMP System.@WStrFromPCharLen
end;
end.
