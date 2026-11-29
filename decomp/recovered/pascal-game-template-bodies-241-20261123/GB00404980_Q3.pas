{$H+,I-,R-,O+,W-}
unit GB00404980_Q3;
interface
const
  cContinuable        = 0;
  cNonDelphiException = $0EEDFAE4;
var
  dep_008F202C: Byte platform;
  dep_008FD014: Pointer;
procedure       NotifyNonDelphiException;
implementation
procedure       NotifyNonDelphiException;
asm
        CMP     BYTE PTR dep_008F202C,0
        JE      @@1
        PUSH    EAX
        PUSH    EAX
        PUSH    EDX
        PUSH    ESP
        PUSH    2
        PUSH    cContinuable
        PUSH    cNonDelphiException
        CALL    dep_008FD014
        ADD     ESP,8
        POP     EAX
@@1:
end;
end.
