unit D7Math;
{ Delphi 7 System/Math floating-point routines whose FPC counterparts compute differently, so the results of the
  original game (simulation, random map generation, sound) are reproduced to the last bit. Written from the
  disassembly of the game executable:
    System.@EXP     0x403414  FPC's Exp uses a more exact argument reduction (other last bits).
    System.@FRAC    0x40343C  same result as FPC's Frac under the game's 64-bit precision; used by Power.
    Math.IntPower   0x439F78  a negative exponent divides once at the end; FPC inverts the base first.
    Math.Power      0x43A02C  uses @EXP and IntPower above.
    Math.Sign       0x43A2AC  Double overload, decided on the bits: NaN gives +1/-1, FPC gives 0.
    Math.SameValue  0x43A2F4  Extended overload; callers pass an Extended epsilon.
    System.@SIN     0x40342C  FSIN; an argument out of its range (|X| >= 2^63, C2 set) gives 0, FPC reduces it.
    System.@COS     0x403404  FCOS, the same.
  On i386 (x87, the product target) the code is the original instruction sequence. On win64 there is no x87
  path; the FPC routines are used there (compile check only, not bit-identical). }
{$I oc3.inc}

interface

uses
  Math;

function D7Exp(X: Extended): Extended;
function D7Frac(X: Extended): Extended;
function D7IntPower(Base: Extended; Exponent: Integer): Extended;
function D7Power(Base, Exponent: Extended): Extended;
function D7Sign(AValue: Double): TValueSign;
function D7SameValue(A, B: Extended; Epsilon: Extended = 0): Boolean;
function D7Sin(X: Extended): Extended;
function D7Cos(X: Extended): Extended;
{ Delphi 7 keeps every half finished expression as Extended (10 bytes) while it calls a function for the rest of it.
  Free Pascal gives the expression the type of its operands and keeps the half as Single or Double: it is rounded once
  more than in the original and the last bits differ (seen in the map generator: 0x7566B7 fstp tbyte, a call, fld
  tbyte). KeepExt(X) in the first half makes the expression Extended, so it is kept like in the original. }
function KeepExt(const X: Extended): Extended;

implementation

function KeepExt(const X: Extended): Extended;
begin
  Result := X;
end;

const
  { ExtendedResolution of Delphi 7 Math (1E-19 * FuzzFactor), the 80-bit constant of the image (0x43A388) }
  cExtendedResolution: array[0..9] of Byte = ($5B, $E1, $4D, $C4, $BE, $94, $95, $E6, $C9, $3F);

{$IFDEF CPUI386}

{ 0x403414: the argument arrives in ST0 in the original; here it is loaded first }
function D7Exp(X: Extended): Extended; assembler;
asm
        fld     tbyte ptr [X]
        fldl2e
        fmulp   st(1), st(0)
        fld     st(0)
        frndint
        fsub    st(1), st(0)
        fxch    st(1)
        f2xm1
        fld1
        faddp   st(1), st(0)
        fscale
        fstp    st(1)
end;

{ 0x40343C }
function D7Frac(X: Extended): Extended; assembler;
asm
        fld     tbyte ptr [X]
        fld     st(0)
        sub     esp, 4
        fnstcw  word ptr [esp]
        fnstcw  word ptr [esp + 2]
        fwait
        or      word ptr [esp + 2], $0F00
        fldcw   word ptr [esp + 2]
        frndint
        fwait
        fldcw   word ptr [esp]
        add     esp, 4
        fsubp   st(1), st(0)
end;

{ 0x439F78: Exponent in EAX, Base on the stack (register convention, as in the original) }
function D7IntPower(Base: Extended; Exponent: Integer): Extended; assembler;
asm
        mov     ecx, eax
        cdq
        fld1
        xor     eax, edx
        sub     eax, edx
        jz      @Done
        fld     tbyte ptr [Base]
        jmp     @Shift
@Square:
        fmul    st(0), st(0)
@Shift:
        shr     eax, 1
        jnc     @Square
        fmul    st(1), st(0)
        jnz     @Square
        fstp    st(0)
        cmp     ecx, 0
        jge     @Done
        fld1
        fdivrp  st(1), st(0)
@Done:
        fwait
end;

{ 0x40342C }
function D7Sin(X: Extended): Extended; assembler;
asm
        fld     tbyte ptr [X]
        fsin
        fnstsw  ax
        sahf
        jnp     @Done
        fstp    st(0)
        fldz
@Done:
end;

{ 0x403404 }
function D7Cos(X: Extended): Extended; assembler;
asm
        fld     tbyte ptr [X]
        fcos
        fnstsw  ax
        sahf
        jnp     @Done
        fstp    st(0)
        fldz
@Done:
end;

{$ELSE}

function D7Exp(X: Extended): Extended;
begin
  Result := System.Exp(X);
end;

function D7Frac(X: Extended): Extended;
begin
  Result := System.Frac(X);
end;

function D7IntPower(Base: Extended; Exponent: Integer): Extended;
begin
  Result := Math.IntPower(Base, Exponent);
end;

function D7Sin(X: Extended): Extended;
begin
  Result := System.Sin(X);
end;

function D7Cos(X: Extended): Extended;
begin
  Result := System.Cos(X);
end;

{$ENDIF}

{ 0x43A02C. The comparisons of the original (FCOMP + SAHF) take an unordered result (NaN) as "equal" and as
  "not greater", which the IsNan tests reproduce. }
function D7Power(Base, Exponent: Extended): Extended;
begin
  if IsNan(Exponent) or (Exponent = 0.0) then
    Result := 1.0
  else if (IsNan(Base) or (Base = 0.0)) and (Exponent > 0.0) then
    Result := 0.0
  else if (Abs(Exponent) <= MaxInt) and (D7Frac(Exponent) = 0.0) then
    Result := D7IntPower(Base, Integer(Trunc(Exponent)))
  else
    Result := D7Exp(Exponent * Ln(Base));
end;

{ 0x43A2AC: zero (either sign) gives 0, otherwise the sign bit decides, NaN included }
function D7Sign(AValue: Double): TValueSign;
var
  Bits: QWord;
begin
  Bits := PQWord(@AValue)^;
  if Bits and QWord($7FFFFFFFFFFFFFFF) = 0 then
    Result := 0
  else if Bits and QWord($8000000000000000) <> 0 then
    Result := -1
  else
    Result := 1;
end;

{ 0x43A2F4 }
function D7SameValue(A, B: Extended; Epsilon: Extended): Boolean;
var
  Res: Extended;
begin
  if IsNan(Epsilon) or (Epsilon = 0) then
  begin
    {$IFDEF CPUI386}
    Res := PExtended(@cExtendedResolution)^;
    {$ELSE}
    Res := 1E-16;
    {$ENDIF}
    Epsilon := Max(Min(Abs(A), Abs(B)) * Res, Res);
  end;
  if A > B then
    Result := (A - B) <= Epsilon
  else
    Result := (B - A) <= Epsilon;
end;

end.
