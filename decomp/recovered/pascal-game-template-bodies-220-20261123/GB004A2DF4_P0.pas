unit GB004A2DF4_P0;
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
procedure VectorLerp(const V1, V2: TVector; T: Single; var VR: TVector);
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ VR := V1 + (V2 - V1) * T (homogeneous).  EAX = @V1, EDX = @V2, ECX = @VR,
  T on the stack; PT (the address of T) is the register variable EBX. }
procedure VectorLerp(const V1, V2: TVector; T: Single; var VR: TVector);
var
  PT: ^Single;
begin
  PT := @T;
  if vSIMD = 1 then
    asm
        { 3DNow!: MM7 = (T, T); XY and ZW pairs }
        MOVD    MM7, [EBX]
        MOVQ    MM0, [EAX]
        MOVQ    MM1, [EDX]
        PUNPCKLDQ MM7, MM7
        PFSUB   MM1, MM0
        PFMUL   MM1, MM7
        MOVQ    MM2, [EAX+8]
        MOVQ    MM3, [EDX+8]
        PFADD   MM0, MM1
        PFSUB   MM3, MM2
        PFMUL   MM3, MM7
        MOVQ    [ECX], MM0
        PFADD   MM2, MM3
        MOVQ    [ECX+8], MM2
        FEMMS
    end
  else begin
    VR[0] := V1[0] + (V2[0] - V1[0]) * PT^;
    VR[1] := V1[1] + (V2[1] - V1[1]) * PT^;
    VR[2] := V1[2] + (V2[2] - V1[2]) * PT^;
    VR[3] := V1[3] + (V2[3] - V1[3]) * PT^;
  end;
end;

end.
