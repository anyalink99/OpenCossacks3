unit GB004A4438_P0;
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
const
  X = 0;
  Y = 1;
  Z = 2;
  W = 3;
procedure MatrixMultiply(const M1, M2: TMatrix; var MResult: TMatrix);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ MResult := M1 * M2 (4x4, row vectors).  EAX = @M1, EDX = @M2, ECX = @MResult.
  The 3DNow! path swaps EAX/ECX so that ECX walks M1 and EAX the result. }
procedure MatrixMultiply(const M1, M2: TMatrix; var MResult: TMatrix);
begin
  if vSIMD = 1 then begin
    asm
        XCHG     ECX, EAX
        { row 0 of M1: broadcast each element and multiply by the rows of M2 }
        MOVQ     MM0, [ECX]
        MOVQ     MM1, [ECX+8]
        MOVQ     MM4, [EDX]
        PUNPCKHDQ MM2, MM0
        MOVQ     MM5, [EDX+16]
        PUNPCKHDQ MM3, MM1
        MOVQ     MM6, [EDX+32]
        PUNPCKLDQ MM0, MM0
        PUNPCKLDQ MM1, MM1
        PFMUL    MM4, MM0
        PUNPCKHDQ MM2, MM2
        PFMUL    MM0, [EDX+8]
        MOVQ     MM7, [EDX+48]
        PFMUL    MM5, MM2
        PUNPCKHDQ MM3, MM3
        PFMUL    MM2, [EDX+24]
        PFMUL    MM6, MM1
        PFADD    MM5, MM4
        PFMUL    MM1, [EDX+40]
        PFADD    MM2, MM0
        PFMUL    MM7, MM3
        PFADD    MM6, MM5
        PFMUL    MM3, [EDX+56]
        PFADD    MM2, MM1
        PFADD    MM7, MM6
        { row 1 of M1; the stores of row 0 are interleaved }
        MOVQ     MM0, [ECX+16]
        PFADD    MM3, MM2
        MOVQ     MM1, [ECX+24]
        MOVQ     [EAX], MM7
        MOVQ     MM4, [EDX]
        MOVQ     [EAX+8], MM3
        PUNPCKHDQ MM2, MM0
        MOVQ     MM5, [EDX+16]
        PUNPCKHDQ MM3, MM1
        MOVQ     MM6, [EDX+32]
        PUNPCKLDQ MM0, MM0
        PUNPCKLDQ MM1, MM1
        PFMUL    MM4, MM0
        PUNPCKHDQ MM2, MM2
        PFMUL    MM0, [EDX+8]
        MOVQ     MM7, [EDX+48]
        PFMUL    MM5, MM2
        PUNPCKHDQ MM3, MM3
        PFMUL    MM2, [EDX+24]
        PFMUL    MM6, MM1
        PFADD    MM5, MM4
        PFMUL    MM1, [EDX+40]
        PFADD    MM2, MM0
        PFMUL    MM7, MM3
        PFADD    MM6, MM5
        PFMUL    MM3, [EDX+56]
        PFADD    MM2, MM1
        PFADD    MM7, MM6
        { row 2 of M1; the stores of row 1 are interleaved }
        MOVQ     MM0, [ECX+32]
        PFADD    MM3, MM2
        MOVQ     MM1, [ECX+40]
        MOVQ     [EAX+16], MM7
        MOVQ     MM4, [EDX]
        MOVQ     [EAX+24], MM3
        PUNPCKHDQ MM2, MM0
        MOVQ     MM5, [EDX+16]
        PUNPCKHDQ MM3, MM1
        MOVQ     MM6, [EDX+32]
        PUNPCKLDQ MM0, MM0
        PUNPCKLDQ MM1, MM1
        PFMUL    MM4, MM0
        PUNPCKHDQ MM2, MM2
        PFMUL    MM0, [EDX+8]
        MOVQ     MM7, [EDX+48]
        PFMUL    MM5, MM2
        PUNPCKHDQ MM3, MM3
        PFMUL    MM2, [EDX+24]
        PFMUL    MM6, MM1
        PFADD    MM5, MM4
        PFMUL    MM1, [EDX+40]
        PFADD    MM2, MM0
        PFMUL    MM7, MM3
        PFADD    MM6, MM5
        PFMUL    MM3, [EDX+56]
        PFADD    MM2, MM1
        PFADD    MM7, MM6
        { row 3 of M1; the stores of row 2 are interleaved }
        MOVQ     MM0, [ECX+48]
        PFADD    MM3, MM2
        MOVQ     MM1, [ECX+56]
        MOVQ     [EAX+32], MM7
        MOVQ     MM4, [EDX]
        MOVQ     [EAX+40], MM3
        PUNPCKHDQ MM2, MM0
        MOVQ     MM5, [EDX+16]
        PUNPCKHDQ MM3, MM1
        MOVQ     MM6, [EDX+32]
        PUNPCKLDQ MM0, MM0
        PUNPCKLDQ MM1, MM1
        PFMUL    MM4, MM0
        PUNPCKHDQ MM2, MM2
        PFMUL    MM0, [EDX+8]
        MOVQ     MM7, [EDX+48]
        PFMUL    MM5, MM2
        PUNPCKHDQ MM3, MM3
        PFMUL    MM2, [EDX+24]
        PFMUL    MM6, MM1
        PFADD    MM5, MM4
        PFMUL    MM1, [EDX+40]
        PFADD    MM2, MM0
        PFMUL    MM7, MM3
        PFADD    MM6, MM5
        PFMUL    MM3, [EDX+56]
        PFADD    MM2, MM1
        PFADD    MM7, MM6
        PFADD    MM3, MM2
        MOVQ     [EAX+48], MM7
        MOVQ     [EAX+56], MM3
        FEMMS
    end;
  end else begin
    MResult[X, X] := M1[X, X] * M2[X, X] + M1[X, Y] * M2[Y, X] + M1[X, Z] * M2[Z, X] + M1[X, W] * M2[W, X];
    MResult[X, Y] := M1[X, X] * M2[X, Y] + M1[X, Y] * M2[Y, Y] + M1[X, Z] * M2[Z, Y] + M1[X, W] * M2[W, Y];
    MResult[X, Z] := M1[X, X] * M2[X, Z] + M1[X, Y] * M2[Y, Z] + M1[X, Z] * M2[Z, Z] + M1[X, W] * M2[W, Z];
    MResult[X, W] := M1[X, X] * M2[X, W] + M1[X, Y] * M2[Y, W] + M1[X, Z] * M2[Z, W] + M1[X, W] * M2[W, W];
    MResult[Y, X] := M1[Y, X] * M2[X, X] + M1[Y, Y] * M2[Y, X] + M1[Y, Z] * M2[Z, X] + M1[Y, W] * M2[W, X];
    MResult[Y, Y] := M1[Y, X] * M2[X, Y] + M1[Y, Y] * M2[Y, Y] + M1[Y, Z] * M2[Z, Y] + M1[Y, W] * M2[W, Y];
    MResult[Y, Z] := M1[Y, X] * M2[X, Z] + M1[Y, Y] * M2[Y, Z] + M1[Y, Z] * M2[Z, Z] + M1[Y, W] * M2[W, Z];
    MResult[Y, W] := M1[Y, X] * M2[X, W] + M1[Y, Y] * M2[Y, W] + M1[Y, Z] * M2[Z, W] + M1[Y, W] * M2[W, W];
    MResult[Z, X] := M1[Z, X] * M2[X, X] + M1[Z, Y] * M2[Y, X] + M1[Z, Z] * M2[Z, X] + M1[Z, W] * M2[W, X];
    MResult[Z, Y] := M1[Z, X] * M2[X, Y] + M1[Z, Y] * M2[Y, Y] + M1[Z, Z] * M2[Z, Y] + M1[Z, W] * M2[W, Y];
    MResult[Z, Z] := M1[Z, X] * M2[X, Z] + M1[Z, Y] * M2[Y, Z] + M1[Z, Z] * M2[Z, Z] + M1[Z, W] * M2[W, Z];
    MResult[Z, W] := M1[Z, X] * M2[X, W] + M1[Z, Y] * M2[Y, W] + M1[Z, Z] * M2[Z, W] + M1[Z, W] * M2[W, W];
    MResult[W, X] := M1[W, X] * M2[X, X] + M1[W, Y] * M2[Y, X] + M1[W, Z] * M2[Z, X] + M1[W, W] * M2[W, X];
    MResult[W, Y] := M1[W, X] * M2[X, Y] + M1[W, Y] * M2[Y, Y] + M1[W, Z] * M2[Z, Y] + M1[W, W] * M2[W, Y];
    MResult[W, Z] := M1[W, X] * M2[X, Z] + M1[W, Y] * M2[Y, Z] + M1[W, Z] * M2[Z, Z] + M1[W, W] * M2[W, Z];
    MResult[W, W] := M1[W, X] * M2[X, W] + M1[W, Y] * M2[Y, W] + M1[W, Z] * M2[Z, W] + M1[W, W] * M2[W, W];
  end;
end;

end.
