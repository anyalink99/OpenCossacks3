unit GB00404A2C_P7;
interface
var
  dep_008F202C: Byte;     { DebugHook }
  dep_008FD014: Pointer;  { RaiseExceptionProc }
procedure NotifyTerminate;
implementation
const
  cContinuable = 0;
  cDelphiTerminate = $0EEDFAE2;
{ Tell the debugger that the current exception is handled and cleaned up, and
  where execution resumes (EDX). }
procedure NotifyTerminate;
asm
        { only when a debugger is attached (DebugHook > 1) }
        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        { RaiseException(cDelphiTerminate, cContinuable, 1, @ResumeAddress) }
        PUSH    EDX
        PUSH    ESP
        PUSH    1
        PUSH    cContinuable
        PUSH    cDelphiTerminate
        CALL    dep_008FD014
        POP     EDX
@@1:
end;
end.
