unit GB00416CA4_O1B;

interface

function StrLen_SSE2_1(const Str: PChar): Cardinal;

implementation

{ FastCode StrLen, SSE2 version: the length of the null-terminated Str.
  Sixteen bytes per pass are compared with zero (PCMPEQB/PMOVMSKB), the
  first block unaligned, then 16-byte aligned blocks.  When the first
  unaligned block could cross a 4 KB page end, bytes are tested one by one
  up to the next 16-byte boundary first. }
function StrLen_SSE2_1(const Str: PChar): Cardinal;
asm
        LEA     ECX, [EAX+16]           { start + 16: the result base }
        TEST    ECX, $FF0
        JZ      @@NearPageEnd           { the first block may cross a page end }
@@FirstBlock:
        PXOR    XMM0, XMM0
        MOVDQU  XMM1, [EAX]             { the first 16 bytes, unaligned }
        ADD     EAX, 16
        PCMPEQB XMM1, XMM0
        PMOVMSKB EDX, XMM1              { one bit per zero byte }
        TEST    EDX, EDX
        JNZ     @@Found
        AND     EAX, -16
@@Loop:                                 { aligned blocks of 16 bytes }
        MOVDQA  XMM1, [EAX]
        ADD     EAX, 16
        PCMPEQB XMM1, XMM0
        PMOVMSKB EDX, XMM1
        TEST    EDX, EDX
        JZ      @@Loop
@@Found:
        BSF     EDX, EDX                { index of the first zero byte in the block }
        ADD     EAX, EDX
        SUB     EAX, ECX
        RET
@@NearPageEnd:                          { byte by byte up to a 16-byte boundary }
        MOV     EDX, EAX
@@ByteLoop:
        CMP     BYTE PTR [EAX], 0
        JZ      @@ByteFound
        ADD     EAX, 1
        TEST    EAX, 15
        JNZ     @@ByteLoop
        JMP     @@FirstBlock
@@ByteFound:
        SUB     EAX, EDX
end;

end.
