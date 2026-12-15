library Wave4Part2;

uses
  OSWBase in 'declarations\OSWBase.pas',
  OSWState in 'declarations\OSWState.pas',
  OSWBitmapFont in 'declarations\OSWBitmapFont.pas',
  OSWGraph in 'declarations\OSWGraph.pas',
  OSWLensFlare in 'declarations\OSWLensFlare.pas',
  OSWMovement in 'declarations\OSWMovement.pas',
  OSWAtmosphere in 'declarations\OSWAtmosphere.pas',
  OSWTrail in 'declarations\OSWTrail.pas',
  OSWObjects in 'declarations\OSWObjects.pas',
  OSWParticleFX in 'declarations\OSWParticleFX.pas',
  OSWFountainFX in 'declarations\OSWFountainFX.pas',
  OSWThorFX in 'declarations\OSWThorFX.pas',
  OSWFireFX in 'declarations\OSWFireFX.pas',
  OSWPerlinPFX in 'declarations\OSWPerlinPFX.pas';

var
  Refs: array[0..30] of TClass;

procedure Keep;
begin
  { External ancestors checked for exact parent InstanceSize }
  Refs[0] := TOSWBaseSceneObject;
  Refs[1] := TOSWImmaterialSceneObject;
  Refs[2] := TOSWSceneObject;
  Refs[3] := TOSWCameraInvariantObject;
  Refs[4] := TOSWMesh;
  Refs[5] := TOSWCustomAtmosphere;
  Refs[6] := TOSWBehaviour;
  Refs[7] := TOSWObjectPostEffect;
  Refs[8] := TOSWCadencedComponent;
  { All 22 target classes }
  Refs[9] := TOSWPerlinPFXManager;
  Refs[10] := TOSWFlatText;
  Refs[11] := TOSWHeightField;
  Refs[12] := TOSWLensFlare;
  Refs[13] := TOSWTextureLensFlare;
  Refs[14] := TOSWMovement;
  Refs[15] := TOSWAtmosphere;
  Refs[16] := TOSWTrail;
  Refs[17] := TOSWDummyCube;
  Refs[18] := TOSWLineBase;
  Refs[19] := TOSWNodedLines;
  Refs[20] := TOSWLines;
  Refs[21] := TOSWBFountainFX;
  Refs[22] := TOSWBThorFX;
  Refs[23] := TOSWBFireFX;
  Refs[24] := TOSWParticleFXManager;
  Refs[25] := TOSWParticleFXEffect;
  Refs[26] := TOSWSourcePFXEffect;
  Refs[27] := TOSWDynamicPFXManager;
  Refs[28] := TOSWLifeColoredPFXManager;
  Refs[29] := TOSWBaseSpritePFXManager;
  Refs[30] := TOSWStateCache;
end;

exports
  Keep;

begin
end.
