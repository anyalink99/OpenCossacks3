unit GB0041731C_FC;

{ FastCode FillChar (Fastcode project), SSE version: hand-written assembler.
  Fills below 32 bytes store the odd last byte and then enter a ladder of word
  stores at a computed address (two bytes of code per byte filled); longer fills
  store the first and last 16 bytes unaligned and the 16-byte aligned middle with
  MOVAPS (MOVNTDQ for fills above 512 KB, bypassing the cache). }

interface

procedure FillChar_SSE(var Dest; Count: Integer; Value: Char);

implementation

procedure FillChar_SSE(var Dest; Count: Integer; Value: Char);
const
  SMALLSIZE   = 32;                     { below: the word-store ladder }
  NONTEMPORAL = -512 * 1024;            { negative byte count beyond which non-temporal stores are used }
asm
        CMP     EDX, SMALLSIZE
        MOV     CH, CL                  { CX = Value in both bytes }
        JL      @@Small
        SUB     EDX, 16
        MOVD    XMM0, ECX               { Value in all 16 bytes of XMM0 }
        PSHUFLW XMM0, XMM0, 0
        PSHUFD  XMM0, XMM0, 0
        MOVUPS  [EAX], XMM0             { first 16 bytes }
        MOVUPS  [EAX+EDX], XMM0         { last 16 bytes }
        MOV     ECX, EAX                { align the middle }
        AND     ECX, 15
        SUB     ECX, 16
        SUB     EAX, ECX
        ADD     EDX, ECX
        ADD     EAX, EDX
        NEG     EDX
        CMP     EDX, NONTEMPORAL
        JB      @@NonTemporalLoop
@@AlignedLoop:                          { 16 aligned bytes per pass }
        MOVAPS  [EAX+EDX], XMM0
        ADD     EDX, 16
        JL      @@AlignedLoop
        RET
@@NonTemporalLoop:                      { large fills: bypass the cache }
        MOVNTDQ [EAX+EDX], XMM0
        ADD     EDX, 16
        JL      @@NonTemporalLoop
        RET
@@Small:
        TEST    EDX, EDX
        JLE     @@Done                  { Count <= 0: nothing to do }
        MOV     [EAX+EDX-1], CL         { the last byte (covers odd counts) }
        AND     EDX, -2
        NEG     EDX                     { enter the ladder Count div 2 stores before its end }
        LEA     EDX, [@@Done+EDX*2]
        JMP     EDX
        NOP
        NOP
        MOV     [EAX+28], CX
        MOV     [EAX+26], CX
        MOV     [EAX+24], CX
        MOV     [EAX+22], CX
        MOV     [EAX+20], CX
        MOV     [EAX+18], CX
        MOV     [EAX+16], CX
        MOV     [EAX+14], CX
        MOV     [EAX+12], CX
        MOV     [EAX+10], CX
        MOV     [EAX+8], CX
        MOV     [EAX+6], CX
        MOV     [EAX+4], CX
        MOV     [EAX+2], CX
        MOV     [EAX], CX               { 3-byte store: the RET keeps the 4-byte steps }
        RET
@@Done:
end;

end.
