unit TestGameplayReview;
{ Translation errors found by comparing the gameplay units routine by routine with the native code. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestGameplayReview = class(TTestCase)
  published
    procedure TestTerrainAlignBoxCentreIgnoresTheTranslationRow;
    procedure TestRowCentreHasNoSideOffset;
    procedure TestLanByteCountersCarry;
  end;

implementation

uses
  OSWVectorTypes, OSWGeometry, XGameObject, XGroup, XLan;

procedure TTestGameplayReview.TestTerrainAlignBoxCentreIgnoresTheTranslationRow;
var
  M: TMatrix;
  P: TVector;
  AMin, AMax, C: TAffineVector;
begin
  { 0x7CEF80 (align the object to the terrain) copies the absolute matrix, replaces its translation row with the
    null point (0x7CEFF8) and only then transforms the box corners; the absolute position is added afterwards. The
    port kept the translation row, so the centre was moved by the object position twice. }
  M := IdentityHmgMatrix;
  M[0][0] := 2;                 { scale X by 2 }
  M[3][0] := 100;               { translation, must be ignored }
  M[3][1] := 200;
  M[3][2] := 300;
  P[0] := 10; P[1] := 20; P[2] := 30; P[3] := 1;
  AMin[0] := -1; AMin[1] := 0; AMin[2] := -2;
  AMax[0] := 3; AMax[1] := 4; AMax[2] := 2;
  C := Sub_007CEF80BoxCentre(AMin, AMax, M, P);
  AssertEquals('x', 12.0, C[0], 1e-5);   { (-2 + 6) / 2 + 10 }
  AssertEquals('y', 22.0, C[1], 1e-5);   { (0 + 4) / 2 + 20 }
  AssertEquals('z', 30.0, C[2], 1e-5);   { (-2 + 2) / 2 + 30 }
end;

procedure TTestGameplayReview.TestRowCentreHasNoSideOffset;
var
  P, D, C: TAffineVector;
begin
  { 0x7B40C4 / 0x7B4218 scale the side offsets by a local that stays 0, not by the half size W. With a direction
    that has a Y part both side vectors equal the direction, so the old port moved the centre by W * MinX. }
  P[0] := 10; P[1] := 0; P[2] := 20;
  D[0] := 0; D[1] := 1; D[2] := 0;
  C := XGroupRowCentre(P, D, 4, 0.5, 0.25, False);
  AssertEquals('last x', 10.0, C[0], 1e-5);
  AssertEquals('last y', -1.0, C[1], 1e-5);   { 0 - 4 * 0.25; the old port gave +1 }
  AssertEquals('last z', 20.0, C[2], 1e-5);
  C := XGroupRowCentre(P, D, 4, 0.5, 0.25, True);
  AssertEquals('first x', 10.0, C[0], 1e-5);
  AssertEquals('first y', 1.0, C[1], 1e-5);   { 0 + 4 * 0.25; the old port gave 3 }
  AssertEquals('first z', 20.0, C[2], 1e-5);
end;

{ XLan 0x5B7674 and the send routines: the byte counters are Int64 (cdq, add, adc); the port added to the low
  word only }
procedure TTestGameplayReview.TestLanByteCountersCarry;
var
  C: array[0..1] of Integer;
begin
  C[0] := -1;                                     { $FFFFFFFF }
  C[1] := 0;
  PortAddBytes(C, 1);
  AssertEquals('low word', 0, C[0]);
  AssertEquals('carry', 1, C[1]);
  PortAddBytes(C, -2);
  AssertEquals('as Int64', Int64($FFFFFFFE), PInt64(@C[0])^);
end;

initialization
  RegisterTest(TTestGameplayReview);
end.
