{$H+,I-,R-,O+,W-}
unit GB00407660_U71;
interface
type
  TRuntimeError = (reNone, reOutOfMemory, reInvalidPtr, reDivByZero,
  reRangeError, reIntOverflow, reInvalidOp, reZeroDivide, reOverflow,
  reUnderflow, reInvalidCast, reAccessViolation, rePrivInstruction,
  reControlBreak, reStackOverflow,
  { reVar* used in Variants.pas }
  reVarTypeCast, reVarInvalidOp,
  reVarDispatch, reVarArrayCreate, reVarNotArray, reVarArrayBounds,
  reAssertionFailed,
  reExternalException, { not used here; in SysUtils }
  reIntfCastError, reSafeCallError
  );
function dep_0040761C(var Dest: IInterface): Pointer;
procedure dep_00403064(errorCode: TRuntimeError);
procedure _IntfCast(var Dest: IInterface; const Source: IInterface; const IID: TGUID);
implementation
function dep_0040761C(var Dest: IInterface): Pointer;
begin
end;
procedure dep_00403064(errorCode: TRuntimeError);
begin
end;
procedure _IntfCast(var Dest: IInterface; const Source: IInterface; const IID: TGUID);
asm
        TEST    EDX,EDX
        JE      dep_0040761C
        PUSH    EDI
        MOV     EDI, EAX   // ptr to dest
        PUSH    0
        PUSH    ESP        // ptr to temp
        PUSH    ECX        // ptr to GUID
        PUSH    EDX        // ptr to source
@@1:    MOV     EAX,[EDX]
        CALL    DWORD PTR [EAX] + VMTOFFSET IInterface.QueryInterface
        TEST    EAX,EAX
        JE      @@2
        MOV     AL,reIntfCastError
        JMP     dep_00403064
@@2:    MOV     EAX, [EDI]
        TEST    EAX, EAX
        JE      @@3
        PUSH    EAX
        MOV     EAX,[EAX]
        CALL    DWORD PTR [EAX] + VMTOFFSET IInterface._Release
@@3:    POP     EAX          // value of temp
        MOV     [EDI], EAX
        POP     EDI
end;
end.
