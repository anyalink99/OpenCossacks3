unit OSWVectorTypes;
{$I oc3.inc}

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

type

PointerToInteger = ^Integer;

type

PointerToTVector = ^TVector;

TAffineVector = array[0..2] of Single;

TVector = array[0..3] of Single;

PVector = PointerToTVector;

PInteger = PointerToInteger;

TMatrix = array[0..3] of TVector;

TAffineMatrix = array[0..2] of TAffineVector;

TColorVector = TVector;

THmgPlane = TVector;

TTexPoint = record
  S, T: Single;
end;

PTexPoint = ^TTexPoint;

TQuaternion = record
  ImagPart: TAffineVector;
  RealPart: Single;
end;

implementation

end.
