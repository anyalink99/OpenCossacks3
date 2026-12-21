unit TestChecksFixes;
{ Routines that wrap around as in the original (32-bit integer overflow of IMUL/ADD), checked in both builds:
  in the checked build (build.py --checks, OC3CHECKS: -Cr -Co -Ct -CR -Sa) they must not raise, and in both
  builds they must give the wrapped values of the original. Expected values: 32-bit two's complement arithmetic.
  Also places that the run-time checks reported in the tests (freed list items, access-class casts). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OC3Random, OSWTexture, XHeightField, XStateMachine;

type
  TTestChecksFixes = class(TTestCase)
  published
    procedure TestRandomIntWraps;
    procedure TestRandomFloatWraps;
    procedure TestMaterialNameHashWraps;
    procedure TestCoverJitterProductWraps;
    procedure TestStateMachineFreesStates;
    procedure TestChecksActive;
  end;

implementation

procedure TTestChecksFixes.TestRandomIntWraps;
var
  Saved: LongInt;
begin
  Saved := OC3Random.RandSeed;
  try
    OC3Random.RandSeed := -1;                    { $FFFFFFFF * $08088405 + 1 = $F7F77BFC (mod 2^32) }
    AssertEquals('value', 96, OC3Random.Random(100));
    AssertEquals('seed', LongInt($F7F77BFC), OC3Random.RandSeed);
  finally
    OC3Random.RandSeed := Saved;
  end;
end;

procedure TTestChecksFixes.TestRandomFloatWraps;
const
  Expected: Extended = 0.2017114118207246;      { 866343917 / 2^32 }
var
  Saved: LongInt;
  E: Extended;
begin
  Saved := OC3Random.RandSeed;
  try
    OC3Random.RandSeed := LongInt($F7F77BFC);
    E := OC3Random.Random;
    AssertEquals('seed', 866343917, OC3Random.RandSeed);
    AssertEquals('value', Expected, E, 1E-12);
  finally
    OC3Random.RandSeed := Saved;
  end;
end;

procedure TTestChecksFixes.TestMaterialNameHashWraps;
begin
  AssertEquals('short name', 3181, TOSWLibMaterial.Sub_004F076C('Stone'));
  { 40 characters: the sum runs out of 32 bits }
  AssertEquals('long name', -97, TOSWLibMaterial.Sub_004F076C(StringOfChar('a', 40)));
end;

procedure TTestChecksFixes.TestCoverJitterProductWraps;
var
  SX, SZ: Single;
begin
  { (M + 1) * (I + 1000) * (J + 1000) = 2709000000 wraps to -1585967296 }
  CoverSimpleJitter(2000, 2000, 300, SX, SZ);
  AssertEquals('SX', 1.198708, SX, 1E-4);
  AssertEquals('SZ', 0.458188, SZ, 1E-4);
end;

procedure TTestChecksFixes.TestStateMachineFreesStates;
var
  M: TXStateMachine;
begin
  { the destructor removes each freed state from the list by its (dangling) pointer, as native }
  M := TXStateMachine.Create;
  M.Sub_00863B8C;
  M.Sub_00863B8C;
  M.Sub_00863B8C;
  AssertEquals('states', 3, M.Sub_00863B54);
  M.Free;
end;

procedure TTestChecksFixes.TestChecksActive;
{$IFDEF OC3CHECKS}
var
  A: array[0..3] of Integer;
  I: Integer;
  Raised: Boolean;
{$ENDIF}
begin
{$IFDEF OC3CHECKS}
  I := 4;
  Raised := False;
  try
    A[I] := 1;
  except
    on ERangeError do
      Raised := True;
  end;
  AssertTrue('range checks are on in the checked build', Raised);
{$ELSE}
  AssertTrue(True);
{$ENDIF}
end;

initialization
  RegisterTest(TTestChecksFixes);
end.
