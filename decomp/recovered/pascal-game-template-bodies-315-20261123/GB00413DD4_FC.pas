unit GB00413DD4_FC;

{ FastMove (Fastcode project, John O'Harrow): forward move with the x87 unit.
  Hand-written assembler: FILD/FISTP move 8 bytes at a time without touching the
  integer registers; the first and last 8 bytes are loaded up front and stored last,
  so the loop can run over qword-aligned destination addresses. }

interface

procedure Forwards_IA32(const Source; var Dest; Count: Integer);

implementation

{Move ECX Bytes from EAX to EDX, where EAX > EDX and ECX > 36 (TINYSIZE)}
procedure Forwards_IA32(const Source; var Dest; Count: Integer);
asm
        FILD    QWORD PTR [EAX]         {First 8}
        LEA     EAX, [EAX+ECX-8]
        LEA     ECX, [EDX+ECX-8]
        PUSH    EDX
        PUSH    ECX
        FILD    QWORD PTR [EAX]         {Last 8}
        NEG     ECX                     {QWORD Align Writes}
        AND     EDX, -8
        LEA     ECX, [ECX+EDX+8]
        POP     EDX
@@Loop:                                 {8 bytes per pass up to the last 8}
        FILD    QWORD PTR [EAX+ECX]
        FISTP   QWORD PTR [EDX+ECX]
        ADD     ECX, 8
        JL      @@Loop
        POP     EAX
        FISTP   QWORD PTR [EDX]         {Last 8}
        FISTP   QWORD PTR [EAX]         {First 8}
end; {Forwards_IA32}

end.
