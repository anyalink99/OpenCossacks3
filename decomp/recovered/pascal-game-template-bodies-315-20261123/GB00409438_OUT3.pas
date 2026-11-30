unit GB00409438_OUT3;

interface

procedure Move60(const Source; var Dest);

implementation

{ Hand-written small fixed-size move: copies exactly 60 bytes from Source (EAX) to
  Dest (EDX) as 7 qwords through the x87 stack (FILD/FISTP of a qword keeps the exact
  bit pattern) plus one trailing dword in ECX.  All loads happen before any store, so
  overlapping Source/Dest are safe. }
procedure Move60(const Source; var Dest);
asm
        FILD    QWORD PTR [EAX]     { load the 7 qwords }
        FILD    QWORD PTR [EAX+8]
        FILD    QWORD PTR [EAX+16]
        FILD    QWORD PTR [EAX+24]
        FILD    QWORD PTR [EAX+32]
        FILD    QWORD PTR [EAX+40]
        FILD    QWORD PTR [EAX+48]
        MOV     ECX, [EAX+56]      { trailing dword }
        MOV     [EDX+56], ECX
        FISTP   QWORD PTR [EDX+48]   { store in reverse (stack) order }
        FISTP   QWORD PTR [EDX+40]
        FISTP   QWORD PTR [EDX+32]
        FISTP   QWORD PTR [EDX+24]
        FISTP   QWORD PTR [EDX+16]
        FISTP   QWORD PTR [EDX+8]
        FISTP   QWORD PTR [EDX]
end;

end.
