unit GB004093C8_OUT3;

interface

procedure Move36(const Source; var Dest);

implementation

{ Hand-written small fixed-size move: copies exactly 36 bytes from Source (EAX) to
  Dest (EDX) as 4 qwords through the x87 stack (FILD/FISTP of a qword keeps the exact
  bit pattern) plus one trailing dword in ECX.  All loads happen before any store, so
  overlapping Source/Dest are safe. }
procedure Move36(const Source; var Dest);
asm
        FILD    QWORD PTR [EAX]     { load the 4 qwords }
        FILD    QWORD PTR [EAX+8]
        FILD    QWORD PTR [EAX+16]
        FILD    QWORD PTR [EAX+24]
        MOV     ECX, [EAX+32]      { trailing dword }
        MOV     [EDX+32], ECX
        FISTP   QWORD PTR [EDX+24]   { store in reverse (stack) order }
        FISTP   QWORD PTR [EDX+16]
        FISTP   QWORD PTR [EDX+8]
        FISTP   QWORD PTR [EDX]
end;

end.
