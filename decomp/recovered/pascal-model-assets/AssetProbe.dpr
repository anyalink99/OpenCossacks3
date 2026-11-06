library AssetProbe;
uses C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',C3File3DS in '..\pascal-3ds-support\C3File3DS.pas', C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',C3ModelMeshABI in '..\pascal-lwo-model\C3ModelMeshABI.pas',C3LWObjects in '..\pascal-lwo-model\C3LWObjects.pas',C3LWOImport in '..\pascal-lwo-model\C3LWOImport.pas',C3OBJSlots in '..\pascal-lwo-model\C3OBJSlots.pas',C3OBJText in '..\pascal-lwo-model\C3OBJText.pas',C3OBJModel,C3OBJModelABI,C3ActorState,C3ActorStateABI;
var Keep:array[0..49]of Pointer;
begin
 Keep[4]:=@TOBJGroup.BuildList;Keep[5]:=@TOBJGroup.CreateOwned;Keep[6]:=@TOBJGroup.AddToTriangles;Keep[7]:=@TOBJGroup.TriangleCount;Keep[8]:=@TOBJModelFile.LoadFromStream;Keep[9]:=@TOBJModelFile.SaveToStream;Keep[10]:=TOBJGroup;Keep[11]:=TOBJModelFile;Keep[12]:=TModelFaceGroup;Keep[13]:=TActor;Keep[14]:=TActorAnimation;Keep[15]:=TActorAnimations;Keep[16]:=TSkeletonFrameView;
Keep[17]:=@TActor.Create;
Keep[18]:=@TActor.Assign;
Keep[19]:=@TActor.SetCurrentFrame;
Keep[20]:=@TActor.SetStartFrame;
Keep[21]:=@TActor.SetEndFrame;
Keep[22]:=@TActor.SetAnimations;
Keep[23]:=@TActor.SetOptions;
Keep[24]:=@TActor.NextBlendFrameIndex;
Keep[25]:=@TActor.NextFrame;
Keep[26]:=@TActor.PrepareMesh;
Keep[27]:=@TActor.ResetMaterial;
Keep[28]:=@TActor.FrameCount;
Keep[29]:=@TActor.Synchronize;
Keep[30]:=@TActor.SetMaterialIndex;
Keep[31]:=@TActor.MaterialCount;
Keep[32]:=@TActor.SetRenderOptions;
Keep[33]:=@TActor.BoneMatrix;
Keep[34]:=@TActor.BonePosition;
Keep[35]:=@TActorAnimations.GetItem;
Keep[36]:=@TActorAnimations.Add;
Keep[37]:=@TActorAnimations.FindName;
Keep[38]:=@TActorAnimations.FindAnimationID;
Keep[39]:=@TActorAnimations.Create;Keep[0]:=@TOBJModelFile.CalcMissingOBJNormals;Keep[1]:=@TOBJGroup.Add;Keep[2]:=@TOBJGroup.PolygonComplete;Keep[3]:=@TOBJGroup.SetMode;
end.
