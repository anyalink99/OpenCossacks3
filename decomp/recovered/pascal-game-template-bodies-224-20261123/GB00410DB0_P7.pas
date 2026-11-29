unit GB00410DB0_P7;
interface
function ReturnAddr: Pointer;
implementation
{ Abort's helper: the caller's return address, read from the caller's frame. }
function ReturnAddr: Pointer;
asm
        MOV     EAX,[EBP + 4]
end;
end.
