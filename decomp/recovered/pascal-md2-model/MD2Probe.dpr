library MD2Probe;
uses
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',
 C3MD2Types,C3MD2MeshABI,C3MorphFrames,C3MD2Reader,C3MD2Import;
var Keep:array[0..23]of Pointer;
procedure Retain;
begin
 Keep[0]:=@C3MD2Reader.TFileMD2.Create;
 Keep[1]:=@C3MD2Reader.TFileMD2.Destroy;
 Keep[2]:=@C3MD2Reader.TFileMD2.FreeLists;
 Keep[3]:=@C3MD2Reader.TFileMD2.LoadFromStream;
 Keep[4]:=@C3MD2Import.TMD2VectorFile.Capabilities;
 Keep[5]:=@C3MD2Import.TMD2VectorFile.LoadFromStream;
 Keep[6]:=@C3MorphFrames.TMeshMorphTarget.CreateOwned;
 Keep[7]:=@C3MorphFrames.TMeshMorphTarget.Destroy;
 Keep[8]:=@C3MorphFrames.TMeshMorphTarget.WriteToFiler;
 Keep[9]:=@C3MorphFrames.TMeshMorphTarget.ReadFromFiler;
 Keep[10]:=@C3MorphFrames.TMeshMorphTargetList.CreateOwned;
 Keep[11]:=@C3MorphFrames.TMeshMorphTargetList.Destroy;
 Keep[12]:=@C3MorphFrames.TMeshMorphTargetList.ReadFromFiler;
 Keep[13]:=@C3MorphFrames.TMeshMorphTargetList.Translate;
 Keep[14]:=@C3MorphFrames.TMeshMorphTargetList.Clear;
 Keep[15]:=@C3MorphFrames.TMeshMorphTargetList.GetMeshMorphTarget;
 Keep[16]:=@C3MorphFrames.TMorphableMeshObject.Create;
 Keep[17]:=@C3MorphFrames.TMorphableMeshObject.Destroy;
 Keep[18]:=@C3MorphFrames.TMorphableMeshObject.WriteToFiler;
 Keep[19]:=@C3MorphFrames.TMorphableMeshObject.ReadFromFiler;
 Keep[20]:=@C3MorphFrames.TMorphableMeshObject.Clear;
 Keep[21]:=@C3MorphFrames.TMorphableMeshObject.Translate;
 Keep[22]:=@C3MorphFrames.TMorphableMeshObject.MorphTo;
 Keep[23]:=Pointer(TMD2VectorFile);
end;
exports Retain;
begin Retain;end.
