unit TestPastTheEnd3;
{ Accesses past the end on the engine side: the height texture of XTerrainData (0x82F5CC, rows stepped by the
  height of the texture) and the material colours of the animated sprite (0x7EE0FC, GL_FRONT only: the state
  cache indexes its colours by Face - GL_FRONT, GL_FRONT_AND_BACK lies past the end of its two faces).
  Build with --checks (range checks) to prove that the accesses stay inside the arrays. GL calls without a current
  context do nothing. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestPastTheEnd3 = class(TTestCase)
  published
    procedure TestHeightTexelOfAWideTexture;
    procedure TestHeightTexelOfAHighTexture;
    procedure TestSpriteColourOnTheFrontFace;
  end;

implementation

uses
  OSWVectorTypes, OSWState, OSWTexture, OSWAnimatedSprite, XTerrainData;

procedure TTestPastTheEnd3.TestHeightTexelOfAWideTexture;
var
  I, J: Integer;
begin
  { wider than high (and square): every texel inside, at the original's place (TH - 1 - J) * TH + I }
  for I := 0 to 7 do
    for J := 0 to 3 do
      AssertEquals('8x4', (3 - J) * 4 + I, PortHeightTexel(I, J, 8, 4));
  AssertEquals('4x4 first', 12, PortHeightTexel(0, 0, 4, 4));
  AssertEquals('4x4 last', 3, PortHeightTexel(3, 3, 4, 4));
end;

procedure TTestPastTheEnd3.TestHeightTexelOfAHighTexture;
var
  I, J, K, Inside, Outside: Integer;
begin
  { 4 wide, 8 high: the original writes up to (8 - 1) * 8 + 3 = 59, the buffer has 32 bytes }
  Inside := 0;
  Outside := 0;
  for I := 0 to 3 do
    for J := 0 to 7 do
    begin
      K := PortHeightTexel(I, J, 4, 8);
      if K = -1 then
      begin
        AssertTrue('past the end', (7 - J) * 8 + I >= 32);
        Inc(Outside);
      end
      else
      begin
        AssertEquals('inside', (7 - J) * 8 + I, K);
        AssertTrue('in the buffer', (K >= 0) and (K < 32));
        Inc(Inside);
      end;
    end;
  AssertEquals('rows 0..3 are written', 16, Inside);
  AssertEquals('rows 4..7 are skipped', 16, Outside);
  AssertEquals('last byte written', 27, PortHeightTexel(3, 4, 4, 8));
  AssertEquals('first byte past the end', -1, PortHeightTexel(0, 3, 4, 8));
end;

procedure TTestPastTheEnd3.TestSpriteColourOnTheFrontFace;
var
  States: TOSWStateCache;
  Sprite: TOSWAnimatedSprite;
  rci: TRenderContextInfo;
  Back: TVector;
begin
  States := TOSWStateCache.Create;
  Sprite := TOSWAnimatedSprite.Create(nil);
  try
    States.Sub_0088F0F0(stLighting);
    States.F10C := 1234;
    States.F110 := 5678;
    Back := States.Sub_0088F778($405);
    Sprite.Animations.Sub_007ED8A8;   { one animation, frame 0 of 0..0, automatic dimensions }
    Sprite.AnimationIndex := 0;
    FillChar(rci, SizeOf(rci), 0);
    rci.GLStates := States;
    Sprite.Sub_004C9A0C(rci);
    { the colour of the sprite: white of the life colour, alpha scaled }
    AssertEquals('front diffuse red', 1, States.Sub_0088F778($404)[0]);
    AssertEquals('front emission green', 1, States.Sub_0088F750($404)[1]);
    AssertEquals('back diffuse untouched', Back[0], States.Sub_0088F778($405)[0]);
    { the fields after the two faces are not overwritten }
    AssertEquals('F10C', 1234, States.F10C);
    AssertEquals('F110', 5678, States.F110);
    AssertTrue('no shader pushed', States.Sub_0088F1A0 = nil);
  finally
    Sprite.Free;
    States.Free;
  end;
end;

initialization
  RegisterTest(TTestPastTheEnd3);
end.
