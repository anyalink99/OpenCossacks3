unit GB0040940C_OUT3;

interface

procedure Move52(const Source; var Dest);

implementation

{ Hand-written small fixed-size move: copies exactly 52 bytes from Source (EAX) to
  Dest (EDX) as 6 qwords through the x87 stack (FILD/FISTP of a qword keeps the exact
  bit pattern) plus one trailing dword in ECX.  All loads happen before any store, so
  overlapping Source/Dest are safe. }
procedure Move52(const Source; var Dest);
asm
        FILD    QWORD PTR [EAX]     { load the 6 qwords }
        FILD    QWORD PTR [EAX+8]
        FILD    QWORD PTR [EAX+16]
        FILD    QWORD PTR [EAX+24]
        FILD    QWORD PTR [EAX+32]
        FILD    QWORD PTR [EAX+40]
        MOV     ECX, [EAX+48]      { trailing dword }
        MOV     [EDX+48], ECX
        FISTP   QWORD PTR [EDX+40]   { store in reverse (stack) order }
        FISTP   QWORD PTR [EDX+32]
        FISTP   QWORD PTR [EDX+24]
        FISTP   QWORD PTR [EDX+16]
        FISTP   QWORD PTR [EDX+8]
        FISTP   QWORD PTR [EDX]
end;

end.
