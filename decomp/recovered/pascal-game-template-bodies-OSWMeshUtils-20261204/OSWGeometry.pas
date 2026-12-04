unit OSWGeometry;

{ Declarations of the native unit OSWGeometry (PACKAGEINFO unit list), the OSW fork of GLScene's VectorGeometry:
  only the single-precision array pointer types that OSWMeshUtils' Get0to255reciproquals returns, as in GLScene's
  VectorGeometry (svn 2004-06-30). They have no TypeInfo and do not reach the image. }

interface

const
  cMaxArray = (MaxInt shr 4);

type
  PFloatVector = ^TFloatVector;
  PFloatArray = PFloatVector;
  PSingleArray = PFloatArray;
  TFloatVector = array[0..cMaxArray] of Single;

implementation

end.
