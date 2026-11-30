unit GB004167F0_OUT2;

interface

function StrCopy_JOH_MMX(Dest: PChar; const Source: PChar): PChar;

implementation

{ Hand-written FastCode StrCopy kernel (MMX): copy the null-terminated Source
  to Dest and return Dest.  The first eight bytes are copied one at a time;
  then Source is qword aligned and whole qwords are copied while none of their
  bytes is #0 (PCMPEQB against zero); the last qword is finished bytewise.
  Overlapping buffers closer than eight bytes take the plain byte loop. }
function StrCopy_JOH_MMX(Dest: PChar; const Source: PChar): PChar;
asm
        PUSH    EAX                     { Result := Dest }
        MOV     ECX, EDX
        SUB     ECX, EAX
        CMP     ECX, 8
        JB      @@ByteLoop              { buffers too close for qword moves }
        MOVZX   ECX, BYTE PTR [EDX]     { first eight bytes, one at a time }
        MOV     [EAX], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+1]
        MOV     [EAX+1], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+2]
        MOV     [EAX+2], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+3]
        MOV     [EAX+3], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+4]
        MOV     [EAX+4], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+5]
        MOV     [EAX+5], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+6]
        MOV     [EAX+6], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+7]
        MOV     [EAX+7], CL
        TEST    CL, CL
        JZ      @@Done
        MOV     ECX, EDX                { align Source down to a qword }
        AND     EDX, -8
        SUB     ECX, EDX
        SUB     EAX, ECX                { and move Dest back by the same amount }
@@QwordLoop:
        ADD     EDX, 8
        ADD     EAX, 8
        PXOR    MM0, MM0
        MOVQ    MM1, [EDX]
        PCMPEQB MM0, MM1                { a byte of $FF marks a #0 }
        PACKSSWB MM0, MM0
        MOVD    ECX, MM0
        TEST    ECX, ECX
        JNZ     @@LastQword
        MOVQ    [EAX], MM1
        JMP     @@QwordLoop
@@LastQword:
        EMMS
        MOVZX   ECX, BYTE PTR [EDX]     { the qword holding the terminator }
        MOV     [EAX], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+1]
        MOV     [EAX+1], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+2]
        MOV     [EAX+2], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+3]
        MOV     [EAX+3], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+4]
        MOV     [EAX+4], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+5]
        MOV     [EAX+5], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+6]
        MOV     [EAX+6], CL
        TEST    CL, CL
        JZ      @@Done
        MOVZX   ECX, BYTE PTR [EDX+7]
        MOV     [EAX+7], CL
@@Done:
        POP     EAX
        RET
@@ByteLoop:
        MOVZX   ECX, BYTE PTR [EDX]
        MOV     [EAX], CL
        ADD     EAX, 1
        ADD     EDX, 1
        TEST    CL, CL
        JNZ     @@ByteLoop
        POP     EAX
end;

end.
