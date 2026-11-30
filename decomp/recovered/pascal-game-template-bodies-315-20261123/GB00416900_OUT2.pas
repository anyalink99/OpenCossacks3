unit GB00416900_OUT2;

interface

function StrCopy_JOH_IA32(Dest: PChar; const Source: PChar): PChar;

implementation

{ Hand-written FastCode StrCopy kernel (IA32): copy the null-terminated Source
  to Dest and return Dest.  Dest is word aligned first; then words are read
  from Source and stored while their high byte is not #0.  A low byte of #0
  ends the copy with a single byte store. EDX holds Source - Dest. }
function StrCopy_JOH_IA32(Dest: PChar; const Source: PChar): PChar;
asm
        SUB     EDX, EAX                { EDX = Source - Dest }
        TEST    EAX, 1
        PUSH    EAX                     { Result := Dest }
        JZ      @@Aligned
        MOVZX   ECX, BYTE PTR [EAX+EDX] { odd Dest: one byte first }
        TEST    CL, CL
        MOV     [EAX], CL
        JZ      @@Done
        ADD     EAX, 1
@@Aligned:                              { sixteen bytes per pass, word stores }
        MOVZX   ECX, BYTE PTR [EAX+EDX]
        TEST    CL, CL
        JZ      @@Byte0
        MOVZX   ECX, WORD PTR [EAX+EDX]
        CMP     ECX, $FF
        MOV     [EAX], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+2]
        TEST    CL, CL
        JZ      @@Byte2
        MOVZX   ECX, WORD PTR [EAX+EDX+2]
        CMP     ECX, $FF
        MOV     [EAX+2], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+4]
        TEST    CL, CL
        JZ      @@Byte4
        MOVZX   ECX, WORD PTR [EAX+EDX+4]
        CMP     ECX, $FF
        MOV     [EAX+4], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+6]
        TEST    CL, CL
        JZ      @@Byte6
        MOVZX   ECX, WORD PTR [EAX+EDX+6]
        CMP     ECX, $FF
        MOV     [EAX+6], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+8]
        TEST    CL, CL
        JZ      @@Byte8
        MOVZX   ECX, WORD PTR [EAX+EDX+8]
        CMP     ECX, $FF
        MOV     [EAX+8], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+10]
        TEST    CL, CL
        JZ      @@Byte10
        MOVZX   ECX, WORD PTR [EAX+EDX+10]
        CMP     ECX, $FF
        MOV     [EAX+10], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+12]
        TEST    CL, CL
        JZ      @@Byte12
        MOVZX   ECX, WORD PTR [EAX+EDX+12]
        CMP     ECX, $FF
        MOV     [EAX+12], CX
        JBE     @@Done
        MOVZX   ECX, BYTE PTR [EAX+EDX+14]
        TEST    CL, CL
        JZ      @@Byte14
        MOVZX   ECX, WORD PTR [EAX+EDX+14]
        MOV     [EAX+14], CX
        ADD     EAX, 16
        CMP     ECX, $FF
        JA      @@Aligned
@@Done:
        POP     EAX
        RET
@@Byte0:                                { terminator in a low byte: store it }
        MOV     [EAX], CL
        POP     EAX
        RET
@@Byte2:
        MOV     [EAX+2], CL
        POP     EAX
        RET
@@Byte4:
        MOV     [EAX+4], CL
        POP     EAX
        RET
@@Byte6:
        MOV     [EAX+6], CL
        POP     EAX
        RET
@@Byte8:
        MOV     [EAX+8], CL
        POP     EAX
        RET
@@Byte10:
        MOV     [EAX+10], CL
        POP     EAX
        RET
@@Byte12:
        MOV     [EAX+12], CL
        POP     EAX
        RET
@@Byte14:
        MOV     [EAX+14], CL
        POP     EAX
end;

end.
