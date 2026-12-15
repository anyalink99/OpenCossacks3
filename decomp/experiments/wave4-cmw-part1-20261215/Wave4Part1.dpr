library Wave4Part1;

uses
  OSWFileStream,
  OSWOpenGL,
  OSWApplicationFileIO,
  OSWScene,
  OSWTexture,
  OSWMesh,
  OSWVectorFileObjects,
  OSWPerlinNoise,
  OSWInstancePool,
  OSWImposter,
  OSWWin32Viewer,
  OSWFullScreenViewer,
  OSWProcTextures,
  OSWAnimatedSprite;

var
  Refs: array[0..33] of TClass;

procedure Keep;
begin
  Refs[0] := OSWFileStream.TOSWMemoryStream;
  Refs[1] := OSWFileStream.TOSWDMemoryStream;
  Refs[2] := OSWFileStream.TOSWZipWriter;
  Refs[3] := OSWFileStream.TOSWZipReader;
  Refs[4] := OSWOpenGL.EOpenGLError;
  Refs[5] := OSWApplicationFileIO.TOSWApplicationFileIO;
  Refs[6] := OSWScene.TOSWSceneObject;
  Refs[7] := OSWScene.TOSWDirectOpenGL;
  Refs[8] := OSWScene.TOSWRenderPoint;
  Refs[9] := OSWScene.TOSWSceneBuffer;
  Refs[10] := OSWTexture.TOSWBlankImage;
  Refs[11] := OSWTexture.TOSWPersistentImage;
  Refs[12] := OSWTexture.TOSWPicFileImage;
  Refs[13] := OSWTexture.TOSWCubeMapImage;
  Refs[14] := OSWTexture.TOSWFloatDataImage;
  Refs[15] := OSWTexture.TOSWShaderTexExItem;
  Refs[16] := OSWMesh.TOSWMesh;
  Refs[17] := OSWVectorFileObjects.TSkeletonBoneList;
  Refs[18] := OSWVectorFileObjects.TSkeletonRootBoneList;
  Refs[19] := OSWVectorFileObjects.TSkeletonBone;
  Refs[20] := OSWVectorFileObjects.TSkinnedMeshObject;
  Refs[21] := OSWVectorFileObjects.TOSWBaseMesh;
  Refs[22] := OSWPerlinNoise.TOSWPerlin3DNoise;
  Refs[23] := OSWInstancePool.TOSWInstancePoolItem;
  Refs[24] := OSWInstancePool.TOSWInstancePoolCollection;
  Refs[25] := OSWImposter.TImposter;
  Refs[26] := OSWImposter.TOSWImposterBuilder;
  Refs[27] := OSWImposter.TOSWStaticImposterBuilderCorona;
  Refs[28] := OSWImposter.TStaticImposter;
  Refs[29] := OSWImposter.TOSWStaticImposterBuilder;
  Refs[30] := OSWWin32Viewer.TOSWSceneViewer;
  Refs[31] := OSWFullScreenViewer.TOSWFullScreenViewer;
  Refs[32] := OSWProcTextures.TOSWProcTextureNoise;
  Refs[33] := OSWAnimatedSprite.TSpriteAnimation;
end;

exports
  Keep;

begin
end.
