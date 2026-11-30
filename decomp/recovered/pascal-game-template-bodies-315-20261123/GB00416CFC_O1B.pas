unit GB00416CFC_O1B;

interface

function StrLen_IA32(const Str: PChar): Cardinal;

implementation

{ FastCode StrLen, IA-32 version: the length of the null-terminated Str.
  The first four bytes are tested one by one, then aligned dwords with the
  zero-byte test ((X - $01010101) and not X and $80808080). }
function StrLen_IA32(const Str: PChar): Cardinal;
asm
        CMP     BYTE PTR [EAX], 0
        JE      @@Zero
        CMP     BYTE PTR [EAX+1], 0
        JE      @@One
        CMP     BYTE PTR [EAX+2], 0
        JE      @@Two
        CMP     BYTE PTR [EAX+3], 0
        JE      @@Three
        PUSH    EAX                     { start of Str }
        AND     EAX, -4
@@Loop:                                 { aligned dwords }
        ADD     EAX, 4
        MOV     EDX, [EAX]
        LEA     ECX, [EDX-$01010101]
        NOT     EDX
        AND     EDX, ECX
        AND     EDX, $80808080          { the high bit of each zero byte }
        JZ      @@Loop
        POP     ECX
        BSF     EDX, EDX
        SHR     EDX, 3                  { index of the first zero byte }
        ADD     EAX, EDX
        SUB     EAX, ECX
        RET
@@Zero:
        XOR     EAX, EAX
        RET
@@One:
        MOV     EAX, 1
        RET
@@Two:
        MOV     EAX, 2
        RET
@@Three:
        MOV     EAX, 3
end;

end.
