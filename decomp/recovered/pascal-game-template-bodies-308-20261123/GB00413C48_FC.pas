unit GB00413C48_FC;

{ FastMove (Fastcode project, John O'Harrow): backward move of 0..36 bytes.
  Hand-written assembler: an unguarded jump table indexed by the byte count; every
  entry moves the dwords of its size class (count mod 4) from the top down and ends
  with the 1..3 bytes at the start. }

interface

procedure SmallBackwardMove;

implementation

{Perform Backward Move of 0..36 Bytes}
{On Entry, ECX = Count, EAX, EDX = Source, Dest.  Destroys ECX}
procedure SmallBackwardMove;
asm
        JMP     DWORD PTR [@@BwdJumpTable+ECX*4]
        NOP                             {Align Jump Table}
@@BwdJumpTable:
        DD      @@Done                  {Removes need to test for zero size move}
        DD      @@Bwd01, @@Bwd02, @@Bwd03, @@Bwd04, @@Bwd05, @@Bwd06, @@Bwd07, @@Bwd08
        DD      @@Bwd09, @@Bwd10, @@Bwd11, @@Bwd12, @@Bwd13, @@Bwd14, @@Bwd15, @@Bwd16
        DD      @@Bwd17, @@Bwd18, @@Bwd19, @@Bwd20, @@Bwd21, @@Bwd22, @@Bwd23, @@Bwd24
        DD      @@Bwd25, @@Bwd26, @@Bwd27, @@Bwd28, @@Bwd29, @@Bwd30, @@Bwd31, @@Bwd32
        DD      @@Bwd33, @@Bwd34, @@Bwd35, @@Bwd36
        { Count mod 4 = 0: whole dwords }
@@Bwd36:
        MOV     ECX, [EAX+32]
        MOV     [EDX+32], ECX
@@Bwd32:
        MOV     ECX, [EAX+28]
        MOV     [EDX+28], ECX
@@Bwd28:
        MOV     ECX, [EAX+24]
        MOV     [EDX+24], ECX
@@Bwd24:
        MOV     ECX, [EAX+20]
        MOV     [EDX+20], ECX
@@Bwd20:
        MOV     ECX, [EAX+16]
        MOV     [EDX+16], ECX
@@Bwd16:
        MOV     ECX, [EAX+12]
        MOV     [EDX+12], ECX
@@Bwd12:
        MOV     ECX, [EAX+8]
        MOV     [EDX+8], ECX
@@Bwd08:
        MOV     ECX, [EAX+4]
        MOV     [EDX+4], ECX
@@Bwd04:
        MOV     ECX, [EAX]
        MOV     [EDX], ECX
        RET
        NOP
        NOP
        NOP
        { Count mod 4 = 3: dwords, the last one overlapping }
@@Bwd35:
        MOV     ECX, [EAX+31]
        MOV     [EDX+31], ECX
@@Bwd31:
        MOV     ECX, [EAX+27]
        MOV     [EDX+27], ECX
@@Bwd27:
        MOV     ECX, [EAX+23]
        MOV     [EDX+23], ECX
@@Bwd23:
        MOV     ECX, [EAX+19]
        MOV     [EDX+19], ECX
@@Bwd19:
        MOV     ECX, [EAX+15]
        MOV     [EDX+15], ECX
@@Bwd15:
        MOV     ECX, [EAX+11]
        MOV     [EDX+11], ECX
@@Bwd11:
        MOV     ECX, [EAX+7]
        MOV     [EDX+7], ECX
@@Bwd07:
        MOV     ECX, [EAX+3]
        MOV     [EDX+3], ECX
        MOV     ECX, [EAX]              {first 4 bytes, overlapping the previous dword}
        MOV     [EDX], ECX
        RET
        NOP
        NOP
        NOP
@@Bwd03:
        MOVZX   ECX, WORD PTR [EAX+1]
        MOV     [EDX+1], CX
        MOVZX   ECX, BYTE PTR [EAX]
        MOV     [EDX], CL
        RET
        NOP
        NOP
        { Count mod 4 = 2: dwords, then a word }
@@Bwd34:
        MOV     ECX, [EAX+30]
        MOV     [EDX+30], ECX
@@Bwd30:
        MOV     ECX, [EAX+26]
        MOV     [EDX+26], ECX
@@Bwd26:
        MOV     ECX, [EAX+22]
        MOV     [EDX+22], ECX
@@Bwd22:
        MOV     ECX, [EAX+18]
        MOV     [EDX+18], ECX
@@Bwd18:
        MOV     ECX, [EAX+14]
        MOV     [EDX+14], ECX
@@Bwd14:
        MOV     ECX, [EAX+10]
        MOV     [EDX+10], ECX
@@Bwd10:
        MOV     ECX, [EAX+6]
        MOV     [EDX+6], ECX
@@Bwd06:
        MOV     ECX, [EAX+2]
        MOV     [EDX+2], ECX
@@Bwd02:
        MOVZX   ECX, WORD PTR [EAX]
        MOV     [EDX], CX
        RET
        NOP
        { Count mod 4 = 1: dwords, then a byte }
@@Bwd33:
        MOV     ECX, [EAX+29]
        MOV     [EDX+29], ECX
@@Bwd29:
        MOV     ECX, [EAX+25]
        MOV     [EDX+25], ECX
@@Bwd25:
        MOV     ECX, [EAX+21]
        MOV     [EDX+21], ECX
@@Bwd21:
        MOV     ECX, [EAX+17]
        MOV     [EDX+17], ECX
@@Bwd17:
        MOV     ECX, [EAX+13]
        MOV     [EDX+13], ECX
@@Bwd13:
        MOV     ECX, [EAX+9]
        MOV     [EDX+9], ECX
@@Bwd09:
        MOV     ECX, [EAX+5]
        MOV     [EDX+5], ECX
@@Bwd05:
        MOV     ECX, [EAX+1]
        MOV     [EDX+1], ECX
@@Bwd01:
        MOVZX   ECX, BYTE PTR [EAX]
        MOV     [EDX], CL
        RET
@@Done:
        RET
end; {SmallBackwardMove}

end.
