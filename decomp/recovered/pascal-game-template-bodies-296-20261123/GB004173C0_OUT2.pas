unit GB004173C0_OUT2;

interface

procedure FillChar_MMX(var Dest; Count: Integer; Value: Char);

implementation

{ Hand-written FastCode FillChar kernel (MMX).  32 bytes or more: the value
  is spread over MM0, the first and last 16 bytes are stored unaligned and the
  rest with qword aligned MOVQ pairs.  Fewer bytes: the last byte is stored,
  then a computed jump enters a run of word stores at the right depth. }
procedure FillChar_MMX(var Dest; Count: Integer; Value: Char);
asm
        CMP     EDX, 32
        MOV     CH, CL                  { the value in both bytes of CX }
        JL      @@Small
        MOVD    MM0, ECX
        MOV     ECX, EAX
        SUB     EDX, 16
        PUNPCKLWD MM0, MM0
        PUNPCKLDQ MM0, MM0              { the value in all eight bytes }
        MOVQ    [EAX], MM0              { first 8 bytes }
        MOVQ    [EAX+EDX], MM0          { last 16 bytes }
        MOVQ    [EAX+EDX+8], MM0
        ADD     EAX, EDX
        AND     ECX, 7                  { align the writes to a qword }
        SUB     ECX, 8
        ADD     EDX, ECX
        NEG     EDX
@@Loop:
        MOVQ    [EAX+EDX], MM0
        MOVQ    [EAX+EDX+8], MM0
        ADD     EDX, 16
        JL      @@Loop
        EMMS
        RET
@@Small:
        TEST    EDX, EDX
        JLE     @@Done
        MOV     [EAX+EDX-1], CL         { the last (odd) byte }
        AND     EDX, -2
        NEG     EDX
        LEA     EDX, [EDX*2+@@Done]     { 4 code bytes per word store }
        JMP     EDX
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
