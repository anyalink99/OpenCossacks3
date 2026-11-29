{$H+,I-,R-,O+,W-}
unit GB0040535C_Q3;
interface
var
  dep_008FD024: TAssertErrorProc;
procedure _Assert(const Message, Filename: AnsiString; LineNumber: Integer);
implementation
procedure _Assert(const Message, Filename: AnsiString; LineNumber: Integer);

asm
        PUSH    EBX

        CMP     dep_008FD024,0

        JNZ     @@1
        MOV     AL,reAssertionFailed
        CALL    Error
        JMP     @@exit

@@1:    PUSH    [ESP+4].Pointer

        CALL    dep_008FD024

@@exit:
        POP     EBX
end;
end.
