unit GB0043A01C;
interface
function Log2(const X: Extended): Extended;
implementation
function Log2(const X: Extended): Extended;
asm
        FLD1
        FLD     X
        FYL2X
        FWAIT
end;
end.
