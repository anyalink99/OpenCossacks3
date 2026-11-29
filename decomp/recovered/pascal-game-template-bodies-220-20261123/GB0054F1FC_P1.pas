unit GB0054F1FC_P1;
{ OSWFile3DS smoothing-group helper (GLScene GLFile3DS heritage). }
interface
function MarkVertex(P: Pointer; Index: Integer): Boolean;
implementation
function MarkVertex(P: Pointer; Index: Integer): Boolean;
// sets the Index-th bit of the bit field at P and returns True if it was already set
asm
        BTS     [EAX], EDX      // CF := old bit Index, then set it
        SETC    AL              // Result := old bit
end;
end.
