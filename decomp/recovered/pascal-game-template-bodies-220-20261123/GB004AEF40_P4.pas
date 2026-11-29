//sym GetCallerReturnAddress
unit GB004AEF40_P4;
interface
function GetCallerReturnAddress: Pointer;
implementation
{ Hand-written assembler in the original: a frameless routine that reads the
  caller's stack frame, which Pascal cannot express. }
function GetCallerReturnAddress: Pointer;
asm
        { EBP still points at the caller's frame: [EBP + 4] is its return address }
        MOV     EAX,[EBP + 4]
end;
end.
