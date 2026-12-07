unit OSWSpline;

{ OSWObjectsLines revision companion (wave 14 ANON17): the XCameraTrack revision's unit with GLScene's SplineXYZ
  added as the boundary dep_004AFA44 (round 236's, TOSWLines.BuildList calls it per curve point).

  XCameraTrack revision companion: the OSW fork of GLScene's Spline (the PACKAGEINFO unit list names it OSWSpline;
  IDR calls its code segment, which holds TCubicSpline's VMT and methods, _Unit96).
  TCubicSpline (VMT 0x4AF4F0, InstanceSize 0x18, no InitTable) with the fields of GLScene's Spline of 2003-12-31
  (four matrix pointers and the point count: 4 + 16 + 4 = 0x18; the accepted pascal-glscene-lifecycle carrier
  svn-2003-12-31 declares them so). SplineAffineVector(t): TAffineVector is a placeholder bound to the native body
  0x4AFA90 (owner decision V1); the constructor and the other methods are outside this description. }

interface

uses OSWVectorTypes;

type
  TCubicSpline = class(TObject)
  private
    matX, matY, matZ, matW: Pointer;
    FNb: Integer;
  public
    function dep_004AFA90(const t: Single): TAffineVector;
    procedure dep_004AFA44(const t: Single; var x, y, z: Single);   { SplineXYZ }
  end;

implementation

function TCubicSpline.dep_004AFA90(const t: Single): TAffineVector; begin end;
procedure TCubicSpline.dep_004AFA44(const t: Single; var x, y, z: Single); begin end;

end.
