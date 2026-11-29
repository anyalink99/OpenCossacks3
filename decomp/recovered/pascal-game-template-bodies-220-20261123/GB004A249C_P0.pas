unit GB004A249C_P0;
interface
type
  TAffineVector = array[0..2] of Single;
  PAffineVector = ^TAffineVector;
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TAffineMatrix = array[0..2] of TAffineVector;
  TMatrix = array[0..3] of TVector;
  TQuaternion = record
    ImagPart: TAffineVector;
    RealPart: Single;
  end;
  PFloat = ^Single;
  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;
var
  dep_008F4C08: Byte;
procedure VectorArrayAdd(const Src: PAffineVectorArray; const Delta: TAffineVector; const Nb: Integer; Dest: PAffineVectorArray);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Dest[i] := Src[i] + Delta for i in 0..Nb-1.
  EAX = Src, EDX = @Delta, ECX = Nb, Dest on the stack }
procedure VectorArrayAdd(const Src: PAffineVectorArray; const Delta: TAffineVector; const Nb: Integer; Dest: PAffineVectorArray);
asm
        OR      ECX, ECX
        JZ      @@End
        TEST    vSIMD, 1
        JNZ     @@3DNow
        { x87 loop, EDI walks Dest }
        PUSH    EDI
        MOV     EDI, Dest
@@FPULoop:
        FLD     DWORD PTR [EAX]
        FADD    DWORD PTR [EDX]
        FSTP    DWORD PTR [EDI]
        FLD     DWORD PTR [EAX+4]
        FADD    DWORD PTR [EDX+4]
        FSTP    DWORD PTR [EDI+4]
        FLD     DWORD PTR [EAX+8]
        FADD    DWORD PTR [EDX+8]
        FSTP    DWORD PTR [EDI+8]
        ADD     EAX, 12
        ADD     EDI, 12
        DEC     ECX
        JNZ     @@FPULoop
        POP     EDI
        JMP     @@End
@@3DNow: { keep Delta in MM0 (XY) / MM1 (Z); EDX walks Dest }
        MOVQ    MM0, [EDX]
        MOVD    MM1, [EDX+8]
        MOV     EDX, Dest
@@3DNowLoop:
        MOVQ    MM2, [EAX]
        MOVD    MM3, [EAX+8]
        PFADD   MM2, MM0
        PFADD   MM3, MM1
        MOVQ    [EDX], MM2
        MOVD    [EDX+8], MM3
        ADD     EAX, 12
        ADD     EDX, 12
        DEC     ECX
        JNZ     @@3DNowLoop
        FEMMS
@@End:
end;

end.
