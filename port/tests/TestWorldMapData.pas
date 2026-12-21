unit TestWorldMapData;
{ UpdateMapData (TXWorld.Sub_007D8A14, 0x7D8A14) labels the world cells: the slope of each terrain triangle in
  degrees picks an angle collision tag; an angle tag replaces only a free cell (0) or an earlier angle tag. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, XCollisionTags, XWorld;

type
  TTestWorldMapData = class(TTestCase)
  private
    function MakeTags: TXAngleCollisionTagCollection;
  published
    procedure TestFlatTrianglesHaveNoSlope;
    procedure TestSlopeAlongAndAcross;
    procedure TestSteepSlope;
    procedure TestSlopeTagRules;
  end;

implementation

const
  Eps = 1e-3;

function TTestWorldMapData.MakeTags: TXAngleCollisionTagCollection;
  procedure Add(C: TXAngleCollisionTagCollection; A, B: Single; T: Integer);
  var
    I: TXAngleCollisionTag;
  begin
    I := C.Sub_005DD4FC;
    I.FStartAngle := A;
    I.FEndAngle := B;
    I.FTag := T;
  end;
begin
  Result := TXAngleCollisionTagCollection.Create;
  Add(Result, 0, 30, 10);
  Add(Result, 30, 90, 20);
end;

procedure TTestWorldMapData.TestFlatTrianglesHaveNoSlope;
begin
  AssertEquals('first triangle', 0, WorldSlopeAngle(5, 5, 5, 5, 1), Eps);
  AssertEquals('second triangle', 0, WorldSlopeAngle(-2, -2, -2, -2, -1), Eps);
end;

procedure TTestWorldMapData.TestSlopeAlongAndAcross;
begin
  AssertEquals('rising along', 45, WorldSlopeAngle(1, 0, 0, 0, 1), Eps);
  AssertEquals('falling along', 45, WorldSlopeAngle(0, 1, 0, 0, 1), Eps);
  AssertEquals('across, first', 45, WorldSlopeAngle(0, 0, 3, 2, 1), Eps);
  AssertEquals('across, second', 45, WorldSlopeAngle(0, 0, 1, 0, -1), Eps);
  AssertEquals('along, second', 45, WorldSlopeAngle(2, 3, 0, 0, -1), Eps);
end;

procedure TTestWorldMapData.TestSteepSlope;
begin
  AssertEquals('60 degrees', 60, WorldSlopeAngle(Sqrt(3), 0, 0, 0, 1), Eps);
  AssertEquals('both directions', 54.7356, WorldSlopeAngle(1, 0, 1, 0, 1), Eps);
end;

procedure TTestWorldMapData.TestSlopeTagRules;
var
  T: TXAngleCollisionTagCollection;
begin
  T := MakeTags;
  try
    AssertEquals('free cell gets the angle tag', 20, WorldSlopeTag(T, 0, 45));
    AssertEquals('bound belongs to the first range', 10, WorldSlopeTag(T, 0, 30));
    AssertEquals('angle tag is replaced', 10, WorldSlopeTag(T, 20, 5));
    AssertEquals('other tag stays', 7, WorldSlopeTag(T, 7, 45));
    AssertEquals('no range: free', 0, WorldSlopeTag(T, 0, 120));
    AssertEquals('no range: angle tag cleared', 0, WorldSlopeTag(T, 20, 120));
  finally
    T.Free;
  end;
end;

initialization
  RegisterTest(TTestWorldMapData);
end.
