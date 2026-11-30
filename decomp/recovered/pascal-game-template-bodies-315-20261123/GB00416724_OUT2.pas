unit GB00416724_OUT2;

interface

function StrComp_JOH_IA32_2(const Str1, Str2: PChar): Integer;

implementation

{ Hand-written FastCode StrComp kernel (IA32, variant 2): compare two
  null-terminated strings; the result is the difference of the first
  differing characters (0 when equal).  EAX = Str1 - Str2, so EDX walks both
  strings; eight characters per pass in two groups of four. }
function StrComp_JOH_IA32_2(const Str1, Str2: PChar): Integer;
asm
        SUB     EAX, EDX
        JE      @@Exit                  { same pointer: equal (EAX = 0) }
@@Loop:
        MOVZX   ECX, BYTE PTR [EAX+EDX]
        CMP     CL, [EDX]
        JNE     @@Differ0
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+1]
        CMP     CL, [EDX+1]
        JNE     @@Differ1
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+2]
        CMP     CL, [EDX+2]
        JNE     @@Differ2
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+3]
        CMP     CL, [EDX+3]
        JNE     @@Differ3
        ADD     EDX, 4
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX]
        CMP     CL, [EDX]
        JNE     @@Differ0
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+1]
        CMP     CL, [EDX+1]
        JNE     @@Differ1
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+2]
        CMP     CL, [EDX+2]
        JNE     @@Differ2
        TEST    CL, CL
        JE      @@Equal
        MOVZX   ECX, BYTE PTR [EAX+EDX+3]
        CMP     CL, [EDX+3]
        JNE     @@Differ3
        ADD     EDX, 4
        TEST    CL, CL
        JNE     @@Loop
@@Equal:
        XOR     EAX, EAX
@@Exit:
        RET
@@Differ3:                              { step EDX to the differing character }
        ADD     EDX, 1
@@Differ2:
        ADD     EDX, 1
@@Differ1:
        ADD     EDX, 1
@@Differ0:
        MOV     EAX, ECX
        MOVZX   EDX, BYTE PTR [EDX]
        SUB     EAX, EDX                { Str1^ - Str2^ }
end;

end.
