unit OSWGeometry;

interface

type
  TVector2f = array[0..1] of Single;
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;
  PMatrixArray = ^TMatrix;
  PVectorArray = ^TVector;
  TColorVector = TVector;

  TRectangle = record
    Left: Integer;
    Top: Integer;
    Width: Integer;
    Height: Integer;
  end;

implementation

end.
