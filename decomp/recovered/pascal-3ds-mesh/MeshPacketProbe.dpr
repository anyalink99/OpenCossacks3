library MeshPacketProbe;
uses
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3PayloadMemory in '..\pascal-3ds-payload\C3PayloadMemory.pas',
 C3MaterialPacket in '..\pascal-3ds-material\C3MaterialPacket.pas',
 C3MeshPacket;
var Keep:array[0..32]of Pointer;
procedure Retain;
begin
 Keep[0]:=@C3MeshPacket.ShowError;
 Keep[1]:=@C3MeshPacket.ShowErrorFormatted;
 Keep[2]:=@C3MeshPacket.AddChild;
 Keep[3]:=@C3MeshPacket.AddChildOrdered;
 Keep[4]:=@C3MeshPacket.FindChunk;
 Keep[5]:=@C3MeshPacket.FindNextChunk;
 Keep[6]:=@C3MeshPacket.InitChunk;
 Keep[7]:=@C3MeshPacket.InitChunkList;
 Keep[8]:=@C3MeshPacket.ReleaseChunk;
 Keep[9]:=@C3MeshPacket.ReleaseChunkList;
 Keep[10]:=@C3MeshPacket.UpdateMatEntryList;
 Keep[11]:=@C3MeshPacket.UpdateNamedObjectList;
 Keep[12]:=@C3MeshPacket.GetMaterialCount;
 Keep[13]:=@C3MeshPacket.FindMatEntryByIndex;
 Keep[14]:=@C3MeshPacket.ReleaseMaterial;
 Keep[15]:=@C3MeshPacket.GetChunkValue;
 Keep[16]:=@C3MeshPacket.GetMaterialByIndex;
 Keep[17]:=@C3MeshPacket.GetMeshCount;
 Keep[18]:=@C3MeshPacket.GetMeshMatCount;
 Keep[19]:=@C3MeshPacket.RelMeshObjField;
 Keep[20]:=@C3MeshPacket.InitMeshObjField;
 Keep[21]:=@C3MeshPacket.InitMeshObj;
 Keep[22]:=@C3MeshPacket.ReleaseMeshObj;
 Keep[23]:=@C3MeshPacket.GetMeshEntryChunk;
 Keep[24]:=@C3MeshPacket.GetMeshByIndex;
 Keep[25]:=@C3MeshPacket.ReleaseLight;
 Keep[26]:=@C3MeshPacket.ReleaseCamera;
 Keep[27]:=@C3MeshPacket.ReleaseCameraMotion;
 Keep[28]:=@C3MeshPacket.ReleaseAmbientLightMotion;
 Keep[29]:=@C3MeshPacket.ReleaseObjectMotion;
 Keep[30]:=@C3MeshPacket.ReleaseOmnilightMotion;
 Keep[31]:=@C3MeshPacket.ReleaseSpotlightMotion;
 Keep[32]:=Pointer(E3DSError);
end;
exports Retain;
begin Retain;end.
