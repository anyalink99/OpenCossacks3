unit C3Utils3DS;
{ Native boundary declarations. Every implementation below is a CPU fixture
  model and is excluded from the installed Pascal layer and source credit. }
interface
uses Classes,C3File3DS,C3Types3DS;
type TReadChunkHook=procedure(Source:TFile3DS;Chunk:PChunk3DS);
     TFileFactoryHook=function(const FileName:String;Mode:Word;AlternativeKind:Boolean):TStream;
var ReadChunkHook:TReadChunkHook;
    FileFactoryHook:TFileFactoryHook;
    MaterialFixture:TMaterial3DS; MeshFixture:TMesh3DS;
    MaterialCountFixture,MeshCountFixture:Integer;
    MaterialReads,MeshReads,ReleaseCalls,MaterialCountReads,MeshCountReads:Integer;
function CreateFileStream(const FileName:String;Mode:Word;AlternativeKind:Boolean=False):TStream;
procedure FixtureReadChunkData(Source:TFile3DS;Chunk:PChunk3DS);
procedure AddChild(Parent, Child: PChunk3DS);
procedure AddChildOrdered(Parent, Child: PChunk3DS);
function  FindChunk(Top: PChunk3DS; Tag: Word): PChunk3DS;
function  FindNextChunk(Local: PChunk3DS; Tag: Word): PChunk3DS;
procedure FreeChunkData(var Chunk: PChunk3DS);
function  GetMaterialByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMaterial3DS;
function  GetMaterialCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
function  GetMeshByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMesh3DS;
function  GetMeshCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
procedure InitChunk(var Chunk: PChunk3DS);
procedure ReleaseCamera(Camera: PCamera3DS);
procedure ReleaseChunk(var Chunk: PChunk3DS);
procedure ReleaseChunkList(var List: PChunkList3DS);
procedure ReleaseLight(Light: PLight3DS);
procedure ReleaseMaterial(Mat: PMaterial3DS);
procedure ReleaseMeshObj(Mesh: PMesh3DS);
procedure ReleaseCameraMotion(Camera: PKFCamera3DS);
procedure ReleaseAmbientLightMotion(Light: PKFAmbient3DS);
procedure ReleaseObjectMotion(Obj: PKFMesh3DS);
procedure ReleaseOmnilightMotion(Light: PKFOmni3DS);
procedure ReleaseSpotlightMotion(Spot: PKFSpot3DS);
implementation
uses SysUtils,C3Const3DS;
function CreateFileStream(const FileName:String;Mode:Word;AlternativeKind:Boolean=False):TStream;
begin
 if not Assigned(FileFactoryHook) then raise Exception.Create('Native file factory boundary requires explicit fixture');
 Result:=FileFactoryHook(FileName,Mode,AlternativeKind);
end;
procedure AddChild(Parent,Child:PChunk3DS);
var Tail:PChunk3DS;
begin
 Child.Sibling:=nil;
 if Parent.Children=nil then Parent.Children:=Child
 else begin Tail:=Parent.Children;while Tail.Sibling<>nil do Tail:=Tail.Sibling;Tail.Sibling:=Child;end;
end;
procedure AddChildOrdered(Parent, Child: PChunk3DS);
var Current,Previous:PChunk3DS;
begin
 Previous:=nil;Current:=Parent.Children;
 while (Current<>nil) and (Current.Tag<Child.Tag) do begin Previous:=Current;Current:=Current.Sibling;end;
 Child.Sibling:=Current;if Previous=nil then Parent.Children:=Child else Previous.Sibling:=Child;
end;
function  FindChunk(Top: PChunk3DS; Tag: Word): PChunk3DS;
var Current:PChunk3DS;
begin
 Current:=Top;Result:=nil;
 while Current<>nil do begin
  if Current.Tag=Tag then begin Result:=Current;Exit;end;
  Result:=FindChunk(Current.Children,Tag);if Result<>nil then Exit;
  Current:=Current.Sibling;
 end;
end;
function  FindNextChunk(Local: PChunk3DS; Tag: Word): PChunk3DS;
begin Result:=Local;while Assigned(Result) do begin if Result.Tag=Tag then Exit;Result:=Result.Sibling;end; end;
procedure FreeChunkData(var Chunk: PChunk3DS);
begin
 if (Chunk=nil) or (Chunk.Data.Dummy=nil) then Exit;
 { Only these typed payloads receive managed values in the explicit fixtures.
   Other allocation tests exercise zero-filled buffers and free them directly. }
 case Chunk.Tag of
  NODE_HDR:Finalize(Chunk.Data.NodeHdr^);
  INSTANCE_NAME,PARENT_NAME:Finalize(Chunk.Data.InstanceName^);
 end;
 FreeMem(Chunk.Data.Dummy);Chunk.Data.Dummy:=nil;
end;
function  GetMaterialByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMaterial3DS;
begin Inc(MaterialReads);Result:=MaterialFixture; end;
function  GetMaterialCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
begin Inc(MaterialCountReads);Result:=MaterialCountFixture; end;
function  GetMeshByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMesh3DS;
begin Inc(MeshReads);Result:=MeshFixture; end;
function  GetMeshCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
begin Inc(MeshCountReads);Result:=MeshCountFixture; end;
procedure InitChunk(var Chunk: PChunk3DS);
begin New(Chunk);FillChar(Chunk^,SizeOf(Chunk^),0); end;
procedure ReleaseCamera(Camera: PCamera3DS);
begin if Assigned(Camera) then begin Inc(ReleaseCalls);Dispose(Camera);end; end;
procedure ReleaseChunk(var Chunk: PChunk3DS);
var Child,Next:PChunk3DS;
begin
 if Chunk=nil then Exit;
 Child:=Chunk.Children;
 while Child<>nil do begin Next:=Child.Sibling;ReleaseChunk(Child);Child:=Next;end;
 FreeChunkData(Chunk);Dispose(Chunk);Chunk:=nil;
end;
procedure ReleaseChunkList(var List: PChunkList3DS);
begin if Assigned(List) then begin Dispose(List);List:=nil;end; end;
procedure ReleaseLight(Light: PLight3DS);
begin if Assigned(Light) then begin Inc(ReleaseCalls);Dispose(Light);end; end;
procedure ReleaseMaterial(Mat: PMaterial3DS);
begin if Assigned(Mat) then begin Inc(ReleaseCalls);Dispose(Mat);end; end;
procedure ReleaseMeshObj(Mesh: PMesh3DS);
begin if Assigned(Mesh) then begin Inc(ReleaseCalls);Dispose(Mesh);end; end;
procedure ReleaseCameraMotion(Camera: PKFCamera3DS);
begin if Assigned(Camera) then begin Inc(ReleaseCalls);Dispose(Camera);end; end;
procedure ReleaseAmbientLightMotion(Light: PKFAmbient3DS);
begin if Assigned(Light) then begin Inc(ReleaseCalls);Dispose(Light);end; end;
procedure ReleaseObjectMotion(Obj: PKFMesh3DS);
begin if Assigned(Obj) then begin Inc(ReleaseCalls);Dispose(Obj);end; end;
procedure ReleaseOmnilightMotion(Light: PKFOmni3DS);
begin if Assigned(Light) then begin Inc(ReleaseCalls);Dispose(Light);end; end;
procedure ReleaseSpotlightMotion(Spot: PKFSpot3DS);
begin if Assigned(Spot) then begin Inc(ReleaseCalls);Dispose(Spot);end; end;
procedure FixtureReadChunkData(Source:TFile3DS;Chunk:PChunk3DS);
begin if Assigned(ReadChunkHook) then ReadChunkHook(Source,Chunk) else raise Exception.Create('Native chunk codec boundary has no fixture hook');end;
end.
