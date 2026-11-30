unit GB00414B3C_FC;

{ FastCode PosEx (Fastcode project), IA-32 version: hand-written
  assembler. Scans S four bytes at a time for the last character of SubStr with the
  "has zero byte" bit trick, then verifies the candidate backwards from the end of
  SubStr. EBX, EDI, ESI and EBP are saved in a 20-byte stack block (no frame). }

interface

function PosEx_IA32(const SubStr, S: string; Offset: Integer = 1): Integer;

implementation

function PosEx_IA32(const SubStr, S: string; Offset: Integer = 1): Integer;
asm
        SUB     ESP, 20                 { save area: EBX, EDI, ESI, EBP, S-1 }
        MOV     [ESP], EBX
        CMP     EAX, 1                  { EBX := -1 if SubStr = nil }
        SBB     EBX, EBX
        SUB     EDX, 1                  { EBX := EBX - 1 if S = nil; EDX = S-1 }
        SBB     EBX, 0
        SUB     ECX, 1                  { ECX = Offset-1 }
        OR      EBX, ECX                { negative if SubStr = nil, S = nil or Offset < 1 }
        JL      @@Nil0
        MOV     [ESP+4], EDI
        MOV     [ESP+8], ESI
        MOV     [ESP+12], EBP
        MOV     [ESP+16], EDX           { S-1: result base }
        MOV     EDI, [EAX-4]            { Length(SubStr) }
        MOV     ESI, [EDX-3]            { Length(S) }
        ADD     ECX, EDI
        CMP     ECX, ESI                { Offset-1 + Length(SubStr) > Length(S)? }
        JG      @@Nil1
        TEST    EDI, EDI                { empty SubStr }
        JE      @@Nil1
        LEA     EBP, [EAX+EDI]          { EBP = end of SubStr }
        ADD     ESI, EDX                { ESI = last char of S }
        MOVZX   EAX, BYTE PTR [EBP-1]   { last char of SubStr ... }
        ADD     EDX, ECX                { EDX = first possible end of a match }
        MOV     AH, AL
        NEG     EDI                     { EDI = -Length(SubStr) }
        MOV     ECX, EAX
        SHL     EAX, 16
        OR      ECX, EAX                { ... repeated in all four bytes of ECX }
@@Loop4:                                { scan four characters per pass }
        ADD     EDX, 4
        CMP     EDX, ESI
        JA      @@Remainder
        MOV     EAX, [EDX-4]
        XOR     EAX, ECX                { matching bytes become zero }
        LEA     EBX, [EAX-$01010101]
        NOT     EAX
        AND     EAX, EBX
        AND     EAX, $80808080          { a zero byte sets its top bit }
        JZ      @@Loop4
        BSF     EAX, EAX                { first matching byte }
        SHR     EAX, 3
        LEA     EDX, [EAX+EDX-3]        { EDX = end of the candidate + 1 }
@@Compare:                              { compare SubStr with the candidate }
        CMP     EDI, -4
        JLE     @@Large
        CMP     EDI, -1
        JE      @@Found                 { one character: already matched }
        MOV     AX, [EBP+EDI]           { 2..3 characters: the leading word }
        CMP     AX, [EDX+EDI]
        JNE     @@Loop4
@@Found:
        LEA     EAX, [EDX+EDI]
        MOV     EBX, [ESP]
        MOV     EDI, [ESP+4]
        MOV     ESI, [ESP+8]
        MOV     EBP, [ESP+12]
        SUB     EAX, [ESP+16]           { 1-based position }
        ADD     ESP, 20
        RET
@@Nil1:                                 { not found }
        MOV     EDI, [ESP+4]
        MOV     ESI, [ESP+8]
        MOV     EBP, [ESP+12]
@@Nil0:
        MOV     EBX, [ESP]
        ADD     ESP, 20
        XOR     EAX, EAX
        RET
@@Remainder:                            { the last 1..3 characters of S }
        MOV     EAX, [ESI-3]
        XOR     EAX, ECX
        LEA     EBX, [EAX-$01010101]
        NOT     EAX
        AND     EAX, EBX
        AND     EAX, $80808080
        JZ      @@Nil1
        LEA     EAX, [EDX-4]
        CMP     CL, [EAX]
        LEA     EDX, [EAX+1]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@Nil1
        LEA     EDX, [EAX+2]
        CMP     CL, [EAX+1]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@Nil1
        LEA     EDX, [EAX+3]
        CMP     CL, [EAX+2]
        JE      @@Compare
        CMP     EDX, ESI
        JA      @@Nil1
        LEA     EDX, [EAX+4]
        JMP     @@Compare
@@Large:                                { 4 or more characters: dword compares }
        MOV     EAX, [EBP-4]            { last dword first }
        CMP     EAX, [EDX-4]
        JNE     @@Loop4
        MOV     EBX, EDI
@@CompareLoop:
        ADD     EBX, 4
        JGE     @@Found
        MOV     EAX, [EBP+EBX-4]
        CMP     EAX, [EDX+EBX-4]
        JE      @@CompareLoop
        JMP     @@Loop4
end;

end.
