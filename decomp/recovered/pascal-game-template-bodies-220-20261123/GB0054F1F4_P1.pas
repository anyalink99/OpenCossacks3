unit GB0054F1F4_P1;
{ OSWFile3DS smoothing-group helper (GLScene GLFile3DS heritage). }
interface
function IsVertexMarked(P: Pointer; Index: Integer): Boolean;
implementation
function IsVertexMarked(P: Pointer; Index: Integer): Boolean;
// tests the Index-th bit of the bit field at P, returns True if it is set
asm
        BT      [EAX], EDX      // CF := bit Index of P^
        SETC    AL              // Result := CF
end;
end.
