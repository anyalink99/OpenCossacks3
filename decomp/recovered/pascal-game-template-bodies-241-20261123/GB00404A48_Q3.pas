{$H+,I-,R-,O+,W-}
unit GB00404A48_Q3;
interface
const
  cContinuable        = 0;
  cDelphiUnhandled    = $0EEDFAE3;
var
  dep_008F202C: Byte platform;
  dep_008FD014: Pointer;
procedure       NotifyUnhandled;
implementation
procedure       NotifyUnhandled;
asm

        PUSH    EAX
        PUSH    EDX
        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        PUSH    ESP
        PUSH    2
        PUSH    cContinuable
        PUSH    cDelphiUnhandled
        CALL    dep_008FD014
@@1:
        POP     EDX
        POP     EAX

end;
end.
