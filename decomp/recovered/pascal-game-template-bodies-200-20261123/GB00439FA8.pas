unit GB00439FA8;
interface
procedure SinCos(const Theta: Extended; var Sin, Cos: Extended);
implementation
procedure SinCos(const Theta: Extended; var Sin, Cos: Extended);
asm
        FLD     Theta
        FSINCOS
        FSTP    tbyte ptr [edx]    // Cos
        FSTP    tbyte ptr [eax]    // Sin
        FWAIT
end;
end.
