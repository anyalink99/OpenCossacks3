{$H+,I-,R-,O+,W-}
unit GB00405CA0_VRV1;
interface
procedure dep_00405C3C(var Dest: WideString; Source: PWideChar; CharLength: Integer);
procedure _WStrFromPWChar(var Dest: WideString; Source: PWideChar);
implementation
procedure dep_00405C3C(var Dest: WideString; Source: PWideChar; CharLength: Integer);
begin
end;
procedure _WStrFromPWChar(var Dest: WideString; Source: PWideChar);
asm
        { ->    EAX     Pointer to WideString (dest)   }
        {       EDX     Pointer to character  (source) }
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
@@5:    JMP     dep_00405C3C
end;
end.
