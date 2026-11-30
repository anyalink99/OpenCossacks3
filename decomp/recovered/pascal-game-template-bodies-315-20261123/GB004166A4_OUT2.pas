unit GB004166A4_OUT2;

interface

function StrComp_JOH_IA32_1(const Str1, Str2: PChar): Integer;

implementation

{ Hand-written FastCode StrComp kernel (IA32, variant 1): compare two
  null-terminated strings; the result is 0, negative or positive like
  SysUtils.StrComp.  ECX = Str1 - Str2, so EDX walks both strings; eight
  characters per pass.  On a difference the carry of the last CMP gives the
  sign (-1 or +1). }
function StrComp_JOH_IA32_1(const Str1, Str2: PChar): Integer;
asm
        SUB     EAX, EDX
        MOV     ECX, EAX
        JE      @@Exit                  { same pointer: equal (EAX = 0) }
@@Loop:
        MOVZX   EAX, BYTE PTR [ECX+EDX]
        CMP     AL, [EDX]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+1]
        CMP     AL, [EDX+1]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+2]
        CMP     AL, [EDX+2]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+3]
        CMP     AL, [EDX+3]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+4]
        CMP     AL, [EDX+4]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+5]
        CMP     AL, [EDX+5]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+6]
        CMP     AL, [EDX+6]
        JNE     @@Differ
        TEST    AL, AL
        JE      @@Exit
        MOVZX   EAX, BYTE PTR [ECX+EDX+7]
        CMP     AL, [EDX+7]
        JNE     @@Differ
        ADD     EDX, 8
        TEST    AL, AL
        JNE     @@Loop
        RET                             { equal: EAX = 0 }
@@Differ:
        SBB     EAX, EAX                { -1 if Str1^ < Str2^, else 0 }
        OR      AL, 1                   { -1 or +1 }
@@Exit:
end;

end.
