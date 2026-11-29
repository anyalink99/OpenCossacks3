unit GB00404964_P7;
interface
var
  dep_008F202C: Byte;     { DebugHook }
  dep_008FD014: Pointer;  { RaiseExceptionProc }
procedure NotifyReRaise;
implementation
const
  cContinuable = 0;
  cDelphiReRaise = $0EEDFADF;
{ Tell the debugger that the next raise re-raises the current non-Delphi exception. }
procedure NotifyReRaise;
asm
        { only when a debugger is attached (DebugHook > 1) }
        CMP     BYTE PTR dep_008F202C,1
        JBE     @@1
        { RaiseException(cDelphiReRaise, cContinuable, 0, nil) }
        PUSH    0
        PUSH    0
        PUSH    cContinuable
        PUSH    cDelphiReRaise
        CALL    dep_008FD014
@@1:
end;
end.
