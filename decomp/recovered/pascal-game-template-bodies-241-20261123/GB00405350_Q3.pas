{$H+,I-,R-,O+,W-}
unit GB00405350_Q3;
interface
var
  dep_008F2004: Pointer;
procedure _RunError(errorCode: Byte);
implementation
procedure _RunError(errorCode: Byte);

asm

        POP     dep_008F2004

        JMP System.@Halt
end;
end.
