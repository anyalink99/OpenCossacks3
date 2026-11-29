unit GB00554F78_P3;

interface

function ArcTan2Single(Y, X: Single): Single;

implementation

{ Hand-written x87: FPATAN computes ArcTan(Y / X) with the quadrant of (X, Y). }
function ArcTan2Single(Y, X: Single): Single;
asm
        FLD     Y
        FLD     X
        FPATAN
end;

end.
