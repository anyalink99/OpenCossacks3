unit GB00416D50_O1B;

interface

function StrLen_SSE2_2(const Str: PChar): Cardinal;

implementation

{ FastCode StrLen, SSE2 version 2: as version 1, with XMM0 cleared before
  the page test and the byte loop continuing straight into the aligned
  block loop. }
function StrLen_SSE2_2(const Str: PChar): Cardinal;
asm
        LEA     ECX, [EAX+16]           { start + 16: the result base }
        TEST    ECX, $FF0
        PXOR    XMM0, XMM0
        JZ      @@NearPageEnd           { the first block may cross a page end }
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
        JMP     @@Loop
@@ByteFound:
        SUB     EAX, EDX
end;

end.
