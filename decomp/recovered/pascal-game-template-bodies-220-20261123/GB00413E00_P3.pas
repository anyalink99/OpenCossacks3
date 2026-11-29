unit GB00413E00_P3;

interface

procedure Backwards_IA32(const Source; var Dest; Count: Integer);

implementation

{ Hand-written FastMove kernel: move Count bytes from Source (EAX) to Dest (EDX)
  backwards, Dest > Source, Count > 8, eight bytes at a time through the x87
  stack (FILD/FISTP qword copy exact bit patterns). }
procedure Backwards_IA32(const Source; var Dest; Count: Integer);
asm
        SUB     ECX, 8
        FILD    QWORD PTR [EAX+ECX]     { last 8 source bytes }
        FILD    QWORD PTR [EAX]         { first 8 source bytes }
        ADD     ECX, EDX
        PUSH    ECX                     { address of the last destination qword }
        AND     ECX, -8                 { qword-align the writes }
        SUB     ECX, EDX
@@Loop:                                 { copy aligned qwords from the end down }
        FILD    QWORD PTR [EAX+ECX]
        FISTP   QWORD PTR [EDX+ECX]
        SUB     ECX, 8
        JG      @@Loop
        POP     EAX
        FISTP   QWORD PTR [EDX]         { first 8 bytes }
        FISTP   QWORD PTR [EAX]         { last 8 bytes }
end;

end.
