unit GB00415480_OUT2;

interface

function PosEx_JOH_IA32(const SubStr, S: AnsiString; Offset: Integer = 1): Integer;

implementation

{ Hand-written FastCode PosEx kernel (IA32): position of SubStr in S at or
  after Offset, 0 when not found.  Same search as Pos_JOH_IA32: the last
  character of SubStr is located four bytes at a time, then the rest of
  SubStr is compared by word or by dword.  The callee-saved registers and
  S - 1 are kept in a 20-byte stack block:
  [ESP] EBX, [ESP+4] EDI, [ESP+8] ESI, [ESP+12] EBP, [ESP+16] S - 1. }
function PosEx_JOH_IA32(const SubStr, S: AnsiString; Offset: Integer = 1): Integer;
asm
        SUB     ESP, 20
        MOV     [ESP], EBX
        CMP     EAX, 1
        SBB     EBX, EBX                { EBX = -1 if SubStr = nil }
        SUB     EDX, 1
        SBB     EBX, 0                  { or S = nil }
        SUB     ECX, 1
        OR      EBX, ECX                { or Offset < 1 }
        JL      @@NilExit
        MOV     [ESP+4], EDI
        MOV     [ESP+8], ESI
        MOV     [ESP+12], EBP
        MOV     [ESP+16], EDX           { S - 1 for the result }
        MOV     EDI, [EAX-4]            { Length(SubStr) }
        MOV     ESI, [EDX-3]            { Length(S) }
        ADD     ECX, EDI
        CMP     ECX, ESI
        JG      @@NotFound
        TEST    EDI, EDI
        JE      @@NotFound
        LEA     EBP, [EAX+EDI]          { end of SubStr }
        ADD     ESI, EDX                { last character of S }
        MOVZX   EAX, BYTE PTR [EBP-1]   { last character of SubStr ... }
        ADD     EDX, ECX
        MOV     AH, AL
        NEG     EDI
        MOV     ECX, EAX
        SHL     EAX, 16
        OR      ECX, EAX                { ... in all four bytes of ECX }
@@Loop:                                 { next dword of S }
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
        MOV     AX, [EBP+EDI]
        CMP     AX, [EDX+EDI]
        JNE     @@Loop
@@Found:
        LEA     EAX, [EDX+EDI]
        MOV     EBX, [ESP]
        MOV     EDI, [ESP+4]
        MOV     ESI, [ESP+8]
        MOV     EBP, [ESP+12]
        SUB     EAX, [ESP+16]
        ADD     ESP, 20
        RET
@@NotFound:
        MOV     EDI, [ESP+4]
        MOV     ESI, [ESP+8]
        MOV     EBP, [ESP+12]
@@NilExit:
        MOV     EBX, [ESP]
        ADD     ESP, 20
        XOR     EAX, EAX
        RET
@@Remainder:                            { last 1..3 characters of S }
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
