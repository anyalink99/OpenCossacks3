unit GB0050E43C_X5;
{ _Unit117: intersection point of two lines, computed on the x87 stack }

interface

const
  dep_008F5CD4: Single = 1E-10;   { parallel-line tolerance }

function LineIntersection(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;

implementation

{ Intersection of the line (X1, Y1)-(X2, Y2) with the line (X3, Y3)-(X4, Y4): returns False when the lines are
  (nearly) parallel, else stores the point X3 + T * (X4 - X3), Y3 + T * (Y4 - Y3) into X and Y. }
function LineIntersection(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
label
  Parallel;
begin
  asm
        { D = (X2 - X1) * (Y3 - Y4) - (Y2 - Y1) * (X3 - X4) }
        FLD     X2
        FSUB    X1
        FLD     Y3
        FSUB    Y4
        FMULP   ST(1), ST
        FLD     Y2
        FSUB    Y1
        FLD     X3
        FSUB    X4
        FMULP   ST(1), ST
        FSUBP   ST(1), ST
        { parallel when Abs(D) <= tolerance }
        FLD     ST(0)
        FABS
        FLD     dep_008F5CD4
        FCOMPP
        FWAIT
        FNSTSW  AX
        SAHF
        JAE     Parallel
        { T = ((X2 - X1) * (Y3 - Y1) - (Y2 - Y1) * (X3 - X1)) / D }
        FLD     X2
        FSUB    X1
        FLD     Y3
        FSUB    Y1
        FMULP   ST(1), ST
        FLD     Y2
        FSUB    Y1
        FLD     X3
        FSUB    X1
        FMULP   ST(1), ST
        FSUBP   ST(1), ST
        FXCH    ST(1)
        FDIVP   ST(1), ST
        { U = 1 - T; X = U * X3 + T * X4; Y = U * Y3 + T * Y4 }
        FLD1
        FSUB    ST, ST(1)
        FLD     ST(0)
        FMUL    X3
        FLD     ST(2)
        FMUL    X4
        FADDP   ST(1), ST
        MOV     EAX, X
        FSTP    DWORD PTR [EAX]
        FMUL    Y3
        FXCH    ST(1)
        FMUL    Y4
        FADDP   ST(1), ST
        MOV     EAX, Y
        FSTP    DWORD PTR [EAX]
        FWAIT
  end;
  Result := True;
  Exit;
Parallel:
  asm
        FFREE   ST(0)                   { drop D }
  end;
  Result := False;
end;

end.
