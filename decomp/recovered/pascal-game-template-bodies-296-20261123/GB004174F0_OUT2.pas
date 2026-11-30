unit GB004174F0_OUT2;

interface

procedure FillChar_SSE(var Dest; Count: Integer; Value: Char);

implementation

{ Hand-written FastCode FillChar kernel (SSE).  32 bytes or more: the value
  is spread over XMM0, the first and last 16 bytes are stored unaligned and
  the rest with aligned 16-byte stores; fills of 512 KB and more use the
  non-temporal MOVNTPS.  Fewer bytes: the last byte is stored, then a
  computed jump enters a run of word stores. }
procedure FillChar_SSE(var Dest; Count: Integer; Value: Char);
asm
        CMP     EDX, 32
        MOV     CH, CL                  { the value in both bytes of CX }
        JL      @@Small
        SUB     EDX, 16
        MOV     [EAX], CX
        MOV     [EAX+2], CX
        MOVSS   XMM0, [EAX]
        SHUFPS  XMM0, XMM0, 0           { the value in all sixteen bytes }
        MOVUPS  [EAX], XMM0             { first 16 bytes }
        MOVUPS  [EAX+EDX], XMM0         { last 16 bytes }
        MOV     ECX, EAX
        AND     ECX, 15                 { align the writes to 16 bytes }
        SUB     ECX, 16
        SUB     EAX, ECX
        ADD     EDX, ECX
        ADD     EAX, EDX
        NEG     EDX
        CMP     EDX, -512 * 1024
        JB      @@Large
@@Loop:
        MOVAPS  [EAX+EDX], XMM0
        ADD     EDX, 16
        JL      @@Loop
        RET
@@Large:                                { bypass the cache }
        MOVNTPS [EAX+EDX], XMM0
        ADD     EDX, 16
        JL      @@Large
        RET
@@Small:
        TEST    EDX, EDX
        JLE     @@Done
        MOV     [EAX+EDX-1], CL         { the last (odd) byte }
        AND     EDX, -2
        NEG     EDX
        LEA     EDX, [EDX*2+@@Done]     { 4 code bytes per word store }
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
        MOV     [EAX], CX
        RET
@@Done:
end;

end.
