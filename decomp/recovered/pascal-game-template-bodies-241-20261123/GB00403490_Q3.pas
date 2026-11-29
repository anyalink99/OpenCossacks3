{$H+,I-,R-,O+,W-}
unit GB00403490_Q3;
interface
var
  dep_008FD02C: procedure;
procedure       _AbstractError;
implementation
procedure       _AbstractError;

asm
        CMP     dep_008FD02C, 0
        JE      @@NoAbstErrProc
        CALL    dep_008FD02C

@@NoAbstErrProc:
        MOV     EAX,210
        JMP System.@RunError
end;
end.
