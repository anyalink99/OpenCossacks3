unit GB0050DFE0_P3;

interface

function CrossProduct2D(X1, Y1, X2, Y2: Single): Single;

implementation

{ Hand-written x87: z component of (X1, Y1) x (X2, Y2), result left in ST(0)
  without the compiler's Result temporary. }
function CrossProduct2D(X1, Y1, X2, Y2: Single): Single;
asm
        FLD     X1
        FMUL    Y2                  { X1 * Y2 }
        FLD     Y1
        FMUL    X2                  { Y1 * X2 }
        FSUBP   ST(1), ST           { X1 * Y2 - Y1 * X2 }
        FWAIT
end;

end.
