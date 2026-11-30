unit GB00417454_OUT2;

interface

procedure FillChar_IA32(var Dest; Count: Integer; Value: Char);

implementation

{ Hand-written FastCode FillChar kernel (IA32).  32 bytes or more: the first
  8 bytes are filled by word stores and loaded on the x87 stack, the last 16
  bytes and then aligned qwords are stored with FST.  Fewer bytes: the last
  byte is stored, then a computed jump enters a run of word stores. }
procedure FillChar_IA32(var Dest; Count: Integer; Value: Char);
asm
        CMP     EDX, 32
        MOV     CH, CL                  { the value in both bytes of CX }
        JL      @@Small
        MOV     [EAX], CX               { first 8 bytes }
        MOV     [EAX+2], CX
        MOV     [EAX+4], CX
        MOV     [EAX+6], CX
        SUB     EDX, 16
        FLD     QWORD PTR [EAX]         { the 8-byte pattern }
        FST     QWORD PTR [EAX+EDX]     { last 16 bytes }
        FST     QWORD PTR [EAX+EDX+8]
        MOV     ECX, EAX
        AND     ECX, 7                  { align the writes to a qword }
        SUB     ECX, 8
        SUB     EAX, ECX
        ADD     EDX, ECX
        ADD     EAX, EDX
        NEG     EDX
@@Loop:
        FST     QWORD PTR [EAX+EDX]
        FST     QWORD PTR [EAX+EDX+8]
        ADD     EDX, 16
        JL      @@Loop
        FFREE   ST(0)
        RET
        NOP
        NOP
        NOP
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
