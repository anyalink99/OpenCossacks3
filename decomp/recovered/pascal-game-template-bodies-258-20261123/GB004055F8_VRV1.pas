{$H+,I-,R-,O+,W-}
unit GB004055F8_VRV1;
interface
procedure dep_004054F0(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
procedure _LStrFromPChar(var Dest: AnsiString; Source: PAnsiChar);
implementation
procedure dep_004054F0(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
begin
end;
procedure _LStrFromPChar(var Dest: AnsiString; Source: PAnsiChar);
asm
        XOR     ECX,ECX
        TEST    EDX,EDX
        JE      @@5
        PUSH    EDX
@@0:    CMP     CL,[EDX+0]
        JE      @@4
        CMP     CL,[EDX+1]
        JE      @@3
        CMP     CL,[EDX+2]
        JE      @@2
        CMP     CL,[EDX+3]
        JE      @@1
        ADD     EDX,4
        JMP     @@0
@@1:    INC     EDX
@@2:    INC     EDX
@@3:    INC     EDX
@@4:    MOV     ECX,EDX
        POP     EDX
        SUB     ECX,EDX
@@5:    JMP     dep_004054F0
end;
end.
