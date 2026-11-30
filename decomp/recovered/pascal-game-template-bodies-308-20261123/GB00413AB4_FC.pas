unit GB00413AB4_FC;

{ FastMove (Fastcode project, John O'Harrow): forward move of 0..36 bytes.
  Hand-written assembler: an unguarded jump table indexed by the byte count; every
  entry falls through the dword moves of its size class (count mod 4) and ends with
  the 1..3 byte remainder. }

interface

procedure SmallForwardMove;

implementation

{Perform Forward Move of 0..36 Bytes}
{On Entry, ECX = Count, EAX = Source+Count, EDX = Dest+Count.  Destroys ECX}
procedure SmallForwardMove;
asm
        JMP     DWORD PTR [@@FwdJumpTable+ECX*4]
        NOP                             {Align Jump Table}
@@FwdJumpTable:
        DD      @@Done                  {Removes need to test for zero size move}
        DD      @@Fwd01, @@Fwd02, @@Fwd03, @@Fwd04, @@Fwd05, @@Fwd06, @@Fwd07, @@Fwd08
        DD      @@Fwd09, @@Fwd10, @@Fwd11, @@Fwd12, @@Fwd13, @@Fwd14, @@Fwd15, @@Fwd16
        DD      @@Fwd17, @@Fwd18, @@Fwd19, @@Fwd20, @@Fwd21, @@Fwd22, @@Fwd23, @@Fwd24
        DD      @@Fwd25, @@Fwd26, @@Fwd27, @@Fwd28, @@Fwd29, @@Fwd30, @@Fwd31, @@Fwd32
        DD      @@Fwd33, @@Fwd34, @@Fwd35, @@Fwd36
        { Count mod 4 = 0: whole dwords }
@@Fwd36:
        MOV     ECX, [EAX-36]
        MOV     [EDX-36], ECX
@@Fwd32:
        MOV     ECX, [EAX-32]
        MOV     [EDX-32], ECX
@@Fwd28:
        MOV     ECX, [EAX-28]
        MOV     [EDX-28], ECX
@@Fwd24:
        MOV     ECX, [EAX-24]
        MOV     [EDX-24], ECX
@@Fwd20:
        MOV     ECX, [EAX-20]
        MOV     [EDX-20], ECX
@@Fwd16:
        MOV     ECX, [EAX-16]
        MOV     [EDX-16], ECX
@@Fwd12:
        MOV     ECX, [EAX-12]
        MOV     [EDX-12], ECX
@@Fwd08:
        MOV     ECX, [EAX-8]
        MOV     [EDX-8], ECX
@@Fwd04:
        MOV     ECX, [EAX-4]
        MOV     [EDX-4], ECX
        RET
        NOP
        { Count mod 4 = 3: dwords, the last one overlapping }
@@Fwd35:
        MOV     ECX, [EAX-35]
        MOV     [EDX-35], ECX
@@Fwd31:
        MOV     ECX, [EAX-31]
        MOV     [EDX-31], ECX
@@Fwd27:
        MOV     ECX, [EAX-27]
        MOV     [EDX-27], ECX
@@Fwd23:
        MOV     ECX, [EAX-23]
        MOV     [EDX-23], ECX
@@Fwd19:
        MOV     ECX, [EAX-19]
        MOV     [EDX-19], ECX
@@Fwd15:
        MOV     ECX, [EAX-15]
        MOV     [EDX-15], ECX
@@Fwd11:
        MOV     ECX, [EAX-11]
        MOV     [EDX-11], ECX
@@Fwd07:
        MOV     ECX, [EAX-7]
        MOV     [EDX-7], ECX
        MOV     ECX, [EAX-4]            {last 4 bytes, overlapping the previous dword}
        MOV     [EDX-4], ECX
        RET
        NOP
@@Fwd03:
        MOVZX   ECX, WORD PTR [EAX-3]
        MOV     [EDX-3], CX
        MOVZX   ECX, BYTE PTR [EAX-1]
        MOV     [EDX-1], CL
        RET
        { Count mod 4 = 2: dwords, then a word }
@@Fwd34:
        MOV     ECX, [EAX-34]
        MOV     [EDX-34], ECX
@@Fwd30:
        MOV     ECX, [EAX-30]
        MOV     [EDX-30], ECX
@@Fwd26:
        MOV     ECX, [EAX-26]
        MOV     [EDX-26], ECX
@@Fwd22:
        MOV     ECX, [EAX-22]
        MOV     [EDX-22], ECX
@@Fwd18:
        MOV     ECX, [EAX-18]
        MOV     [EDX-18], ECX
@@Fwd14:
        MOV     ECX, [EAX-14]
        MOV     [EDX-14], ECX
@@Fwd10:
        MOV     ECX, [EAX-10]
        MOV     [EDX-10], ECX
@@Fwd06:
        MOV     ECX, [EAX-6]
        MOV     [EDX-6], ECX
@@Fwd02:
        MOVZX   ECX, WORD PTR [EAX-2]
        MOV     [EDX-2], CX
        RET
        NOP
        NOP
        NOP
        { Count mod 4 = 1: dwords, then a byte }
@@Fwd33:
        MOV     ECX, [EAX-33]
        MOV     [EDX-33], ECX
@@Fwd29:
        MOV     ECX, [EAX-29]
        MOV     [EDX-29], ECX
@@Fwd25:
        MOV     ECX, [EAX-25]
        MOV     [EDX-25], ECX
@@Fwd21:
        MOV     ECX, [EAX-21]
        MOV     [EDX-21], ECX
@@Fwd17:
        MOV     ECX, [EAX-17]
        MOV     [EDX-17], ECX
@@Fwd13:
        MOV     ECX, [EAX-13]
        MOV     [EDX-13], ECX
@@Fwd09:
        MOV     ECX, [EAX-9]
        MOV     [EDX-9], ECX
@@Fwd05:
        MOV     ECX, [EAX-5]
        MOV     [EDX-5], ECX
@@Fwd01:
        MOVZX   ECX, BYTE PTR [EAX-1]
        MOV     [EDX-1], CL
        RET
@@Done:
        RET
end; {SmallForwardMove}

end.
