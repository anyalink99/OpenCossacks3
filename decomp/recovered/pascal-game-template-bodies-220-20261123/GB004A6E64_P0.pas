unit GB004A6E64_P0;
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
function ClampValue(const AValue, AMin, AMax: Single): Single;
implementation
var
  vSIMD: Byte absolute dep_008F4C08; { 1 when the CPU supports AMD 3DNow! }
{ Result := AValue limited to [AMin, AMax]. }
function ClampValue(const AValue, AMin, AMax: Single): Single;
begin
  asm
        TEST    vSIMD, 1
        JZ      @@FPU
        MOVD    MM0, AValue
        MOVD    MM1, AMin
        MOVD    MM2, AMax
        PFMAX   MM0, MM1
        PFMIN   MM0, MM2
        MOVD    AValue, MM0
        FEMMS
        POP     ECX                 { release the Result slot }
        FLD     AValue
        POP     EBP
        RET     12
@@FPU:
  end;
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

end.
