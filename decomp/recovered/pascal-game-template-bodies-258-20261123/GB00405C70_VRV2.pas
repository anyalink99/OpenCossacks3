{$H+,I-,R-,O+,W-}
unit GB00405C70_VRV2;
interface
procedure dep_00405BB0(var Dest: WideString; Source: PAnsiChar; Length: Integer);
procedure _WStrFromPChar(var Dest: WideString; Source: PAnsiChar);
implementation
procedure dep_00405BB0(var Dest: WideString; Source: PAnsiChar; Length: Integer); begin end;
procedure _WStrFromPChar(var Dest: WideString; Source: PAnsiChar);
asm
  { ->    EAX     Pointer to WideString (dest)   }
        {       EDX     Pointer to character  (source) }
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
@@5:    JMP     dep_00405BB0
end;
end.
