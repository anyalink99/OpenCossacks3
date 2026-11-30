unit GB0041515C_OUT2;

interface

function Pos_JOH_IA32(const SubStr: AnsiString; const Str: AnsiString): Integer;

implementation

{ Hand-written FastCode Pos kernel (IA32): position of SubStr in Str, 0 when
  not found.  The last character of SubStr is searched four bytes at a time
  (zero-byte test on Dword xor Mask); each hit compares the rest of SubStr,
  by word for short substrings and by dword for longer ones.
  EBP = end of SubStr, EDI = -Length(SubStr), ESI = end of Str, ECX = Mask. }
function Pos_JOH_IA32(const SubStr: AnsiString; const Str: AnsiString): Integer;
asm
        PUSH    EBX
        CMP     EAX, 1
        SBB     EBX, EBX                { EBX = -1 if SubStr = nil }
        SUB     EDX, 1
        SBB     EBX, 0                  { EBX < 0 if either string is nil }
        JL      @@NilExit
        PUSH    EDI
        PUSH    ESI
        PUSH    EBP
        PUSH    EDX                     { Str - 1 for the result }
        MOV     EDI, [EAX-4]            { Length(SubStr) }
        MOV     ESI, [EDX-3]            { Length(Str) }
        CMP     EDI, ESI
        JG      @@NotFound
        TEST    EDI, EDI
        JE      @@NotFound
        LEA     EBP, [EAX+EDI]          { end of SubStr }
        ADD     ESI, EDX                { last character of Str }
        MOVZX   EAX, BYTE PTR [EBP-1]   { last character of SubStr ... }
        ADD     EDX, EDI
        MOV     AH, AL
        NEG     EDI
        MOV     ECX, EAX
        SHL     EAX, 16
        OR      ECX, EAX                { ... in all four bytes of ECX }
@@Loop:                                 { next dword of Str }
        ADD     EDX, 4
        CMP     EDX, ESI
        JA      @@Remainder
        MOV     EAX, [EDX-4]
        XOR     EAX, ECX
        LEA     EBX, [EAX-$01010101]
        NOT     EAX
        AND     EAX, EBX
        AND     EAX, $80808080          { a zero byte marks a match }
        JZ      @@Loop
        BSF     EAX, EAX
        SHR     EAX, 3
        LEA     EDX, [EAX+EDX-3]        { just after the matching character }
@@Compare:
        CMP     EDI, -4
        JLE     @@LongCompare
        CMP     EDI, -1
        JE      @@Found                 { one character SubStr }
        MOVZX   EAX, WORD PTR [EBP+EDI]
        CMP     AX, [EDX+EDI]
        JNE     @@Loop
@@Found:
        LEA     EAX, [EDX+EDI]
        POP     EDX
        POP     EBP
        POP     ESI
        POP     EDI
        POP     EBX
        SUB     EAX, EDX
        RET
@@NotFound:
        POP     EDX
        POP     EBP
        POP     ESI
        POP     EDI
@@NilExit:
        POP     EBX
        XOR     EAX, EAX
        RET
@@Remainder:                            { last 1..3 characters of Str }
        MOV     EAX, [ESI-3]
        XOR     EAX, ECX
        LEA     EBX, [EAX-$01010101]
        NOT     EAX
        AND     EAX, EBX
        AND     EAX, $80808080
        JZ      @@NotFound
        LEA     EAX, [EDX-4]
        CMP     CL, [EAX]
        LEA     EDX, [EAX+1]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@NotFound
        LEA     EDX, [EAX+2]
        CMP     CL, [EAX+1]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@NotFound
        LEA     EDX, [EAX+3]
        CMP     CL, [EAX+2]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@NotFound
        LEA     EDX, [EAX+4]
        JMP     @@Compare
@@LongCompare:                          { compare SubStr backwards by dword }
        MOV     EAX, [EBP-4]
        CMP     EAX, [EDX-4]
        JNE     @@Loop
        MOV     EBX, EDI
@@CompareLoop:
        ADD     EBX, 4
        JGE     @@Found
        MOV     EAX, [EBP+EBX-4]
        CMP     EAX, [EDX+EBX-4]
        JE      @@CompareLoop
        JMP     @@Loop
end;

end.
