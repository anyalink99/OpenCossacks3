unit OSWGeometry;

{ XCameraTrack revision companion: the OSW fork of GLScene's VectorGeometry (the PACKAGEINFO unit list names it
  OSWGeometry; IDR calls its code segment _Unit87) as far as this layer needs it. TRectangle is GLScene's record
  (the parameter type TOnCustomPerspective's TypeInfo 0x4C82FC names); the two routines are placeholders bound to the
  native bodies (owner decision V1): VectorDistance of two affine vectors (0x4A3910) and SetVector of an affine vector
  from three components (0x4A22F4), with GLScene's signatures. }

interface

uses OSWVectorTypes;

type
  TRectangle = record
    Left, Top, Width, Height: Integer;
  end;

function dep_004A3910(const v1, v2: TAffineVector): Single;
procedure dep_004A22F4(var v: TAffineVector; const x, y, z: Single);

implementation

function dep_004A3910(const v1, v2: TAffineVector): Single; begin Result := 0; end;
procedure dep_004A22F4(var v: TAffineVector; const x, y, z: Single); begin end;

end.
