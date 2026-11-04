library MeshProbe;
uses C3MeshGeometry,C3MeshNative,C3MeshDerived;
function KeepBase:TClass;begin Result:=TBaseMeshObject;end;
function KeepMesh:TClass;begin Result:=TMeshObject;end;
function KeepList:TClass;begin Result:=TMeshObjectList;end;
procedure KeepMethods(B:TBaseMeshObject;M:TMeshObject;L:TMeshObjectList;V:TAffineVectorList;I:TIntegerList;W:TVirtualWriter;R:TVirtualReader;var A:TAffineVector;var K:Integer;var C:TRenderContextInfo);
begin
 B.SetVertices(V);B.SetNormals(V);B.BuildNormals(I,momTriangles,I);B.EnsureExtents;B.ContributeToBarycenter(A,K);B.Translate(A);B.ExtractTriangles(V,V);
 M.DeclareArraysToOpenGL(C);M.DisableOpenGLArrays(C);M.EnableLightMapArray(C);M.DisableLightMapArray(C);M.GetTriangleData(K,V,A,A,A);M.GetTriangleNormals(K,A,A,A);M.GetTriangleTexCoords(K,A,A,A);M.AccumulateTriangleData(K,V,A,A,A);M.BuildTangentSpace;M.SetTexCoords(V);M.SetColors(TVectorList(V));M.ExtraTexCoords(K);M.GetPrimaryTexCoords;M.GetSecondaryTexCoords;M.SetPrimaryUV(K);M.SetSecondaryUV(K);
 M.PrepareMaterialLibraryCache(nil);M.DropMaterialLibraryCache;M.PointInObject(A);M.TriangleCount;
 L.FastMorphRender(C,K);L.MorphTo(K);L.Lerp(K,K,0.5);L.MorphTargetCount;L.SetSecondaryUV(K);L.SetSkinVertexCount(K);L.SetSkinBoneCount(K);L.SkinVertexCount;L.GetMeshObject(K);L.Translate(A);L.GetExtents(A,A);L.TriangleCount;L.PrepareMaterialLibraryCache(nil);L.DropMaterialLibraryCache;
 M:=TMeshObject.CreateOwned(L);L:=TMeshObjectList.CreateOwned(nil);B:=TBaseMeshObject.Create;
end;
function KeepFace:TClass;begin Result:=TFaceGroup;end;
function KeepExternal:TClass;begin Result:=TExternalSkeletonMesh;end;
function KeepMorph:TClass;begin Result:=TMorphableMeshView;end;
function KeepSkin:TClass;begin Result:=TSkinnedMeshView;end;
exports KeepFace,KeepExternal,KeepMorph,KeepSkin,KeepBase,KeepMesh,KeepList,KeepMethods;
begin end.
