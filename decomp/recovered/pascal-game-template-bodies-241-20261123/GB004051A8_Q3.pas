{$H+,I-,R-,O+,W-}
unit GB004051A8_Q3;
interface
var
  dep_008F2000: Integer;
  dep_008FD638: TInitContext;
procedure       ExitDll;
implementation
procedure       ExitDll;
asm
    // Linux:
    // Setting dep_008F2000 to non-zero in library initialization to force
    // module load failure is not supported in Linux.  There is no way to
    // communicate failure back to the Linux loader.
    // Upon error in library initialization, all initialized units will be
    // finalized.  Subsequent calls into exported library functions that
    // make use of initialized data or RTL routines will fail.
    // dep_008F2000 <> zero indicates that the library failed its initialization.


        { Return False if dep_008F2000 <> 0, and set dep_008F2000 to 0 }
        XOR     EAX,EAX
        XCHG    EAX, dep_008F2000
        NEG     EAX
        SBB     EAX,EAX
        INC     EAX


        { Restore the dep_008FD638 }

        MOV     EDI, offset dep_008FD638


        MOV     EBX,[EDI].TInitContext.DLLSaveEBX
        MOV     EBP,[EDI].TInitContext.DLLSaveEBP
        PUSH    [EDI].TInitContext.DLLSaveESI
        PUSH    [EDI].TInitContext.DLLSaveEDI

        MOV     ESI,[EDI].TInitContext.OuterContext
        MOV     ECX,(type TInitContext)/4
        REP     MOVSD
        POP     EDI
        POP     ESI

        LEAVE

        RET     12


end;
end.
