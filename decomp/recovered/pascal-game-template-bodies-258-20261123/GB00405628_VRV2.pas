{$H+,I-,R-,O+,W-}
unit GB00405628_VRV2;
interface
procedure dep_0040555C(var Dest: AnsiString; Source: PWideChar; Length: Integer);
procedure _LStrFromPWChar(var Dest: AnsiString; Source: PWideChar);
implementation
procedure dep_0040555C(var Dest: AnsiString; Source: PWideChar; Length: Integer); begin end;
procedure _LStrFromPWChar(var Dest: AnsiString; Source: PWideChar);
asm
        XOR     ECX,ECX
        TEST    EDX,EDX
        JE      @@5
        PUSH    EDX
@@0:    CMP     CX,[EDX+0]
        JE      @@4
        CMP     CX,[EDX+2]
        JE      @@3
        CMP     CX,[EDX+4]
        JE      @@2
        CMP     CX,[EDX+6]
        JE      @@1
        ADD     EDX,8
        JMP     @@0
@@1:    ADD     EDX,2
@@2:    ADD     EDX,2
@@3:    ADD     EDX,2
@@4:    MOV     ECX,EDX
        POP     EDX
        SUB     ECX,EDX
        SHR     ECX,1
@@5:    JMP     dep_0040555C
end;
end.
