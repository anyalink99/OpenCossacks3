"""Execute real installed sector builders with explicit owned allocation models."""
import copy,json,subprocess
import build
loader=build.load('_sector94_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')
HEADER=r'''program Sector94Mapped;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}{$B-}
uses Windows,SysUtils,Classes,SectorGeometry94;
type PCard=^Cardinal;TCallbacks=class procedure Query(var Faces:TFaceDescriptions;var Count:Byte;X,Y:Single);end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Calls,Models,Grows,Queries,I,J,K,N,Count,FaceCount,Growth,ExpectedIndex,QueryIndex:Integer;
 ContextBuffer,ContextBefore:array[-16..475]of Byte;
 SectorBuffer:array[-16..63]of Byte;GroupBuffer:array[-16..31]of Byte;
 ListBuffer:array[-16..43]of Byte;HandleBuffer:array[-16..27]of Byte;
 FieldBuffer:array[0..175]of Byte;LibraryBuffer:array[0..55]of Byte;MaterialsBuffer:array[0..3]of Byte;
 Context:TBuildContext94;Sector:TSector94;Group:TFaceGroup94;
 Vertices:TVertexArray;Buckets:TFaceBucketArray;Source,SourceBefore:TSourceVertex;
 Previous,Current,PreviousBefore,CurrentBefore:array[0..4]of TSourceVertex;Spy:TCallbacks;Event:TFaceQuery;Method:TMethod;
 Address,A,B,C,Arg1,Arg2,Returned:Pointer;StackWords:Integer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 Edited:Boolean;HandleValue:Cardinal;Saved:array[0..1063]of Byte;Positions:array[0..1063]of Pointer;SavedCount:Integer;
 ExpectedX,ExpectedY:Single;
procedure Check(V:Boolean);begin Inc(Checks);if not V then begin WriteLn('Sector94 failure ',Checks,' i=',I,' j=',J,' k=',K,' calls=',Calls);Halt(71);end;end;
procedure Invoke;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 cmp StackWords,0
 je @@ready
 push Arg1
 cmp StackWords,1
 je @@ready
 push Arg2
@@ready:
 mov eax,A
 mov edx,B
 mov ecx,C
 call dword ptr [Address]
 mov Returned,eax
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure CallAt(RVA:Cardinal);
begin Address:=Pointer(Cardinal(Image)+RVA);Invoke;Inc(Calls);Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
procedure OnVector(var V:TVector4;X,Y,Z,W:Single);
begin Inc(Models);Check(W=1);V.X:=X;V.Y:=Y;V.Z:=Z;V.W:=W;end;
function OnMaterialCount(Owner:Pointer):Integer;
begin Inc(Models);Check(Owner=@MaterialsBuffer[0]);Result:=2;end;
function OnListCreate(Cls:Pointer;Flag:Byte):Pointer;
begin Inc(Models);Check(Cls=Pointer(Cardinal(Image)+$49D228));Check(Flag=1);Result:=@ListBuffer[0];end;
function OnListGet(Owner:Pointer;Index:Integer):TObject;
begin Inc(Models);Check(Owner=@ListBuffer[0]);Check(Index=ExpectedIndex);Result:=TObject(@GroupBuffer[0]);end;
function OnHandleCreate(Cls:Pointer;Flag:Byte):Pointer;
begin Inc(Models);Check(Cls=Pointer(Cardinal(Image)+$0BF388));Check(Flag=1);Result:=@HandleBuffer[0];end;
procedure GrowData(Slot,TypeInfo:Pointer;Dims,Len:Integer);
var Q:Integer;Found:Boolean;
begin
 Inc(Models);Inc(Grows);Check(Dims=1);
 if TypeInfo=Pointer(Cardinal(Image)+$4122AC)then begin
  Check(Slot=Pointer(Cardinal(Context)+$1B8));Check(PPointer(Slot)^=Pointer(Vertices));Check(Len=Context.VertexCount+Growth);
  SetLength(Vertices,Len);PPointer(Slot)^:=Pointer(Vertices);
 end else begin
  Check(TypeInfo=Pointer(Cardinal(Image)+$4122EC));Found:=False;
  for Q:=0 to 1 do if Slot=@Buckets[Q].Quads then begin Check(Len=Buckets[Q].Count);SetLength(Buckets[Q].Quads,Len);Found:=True;end;
  Check(Found);
 end;
end;
procedure OnGrow;assembler;
asm
 push ebp
 mov ebp,esp
 push dword ptr [ebp+8]
 call GrowData
 pop ebp
 ret
end;
procedure TCallbacks.Query(var Faces:TFaceDescriptions;var Count:Byte;X,Y:Single);
var Q,R:Integer;
begin
 Inc(Queries);Check(Self=Spy);Check(@Faces=Pointer(Cardinal(Context)+$50));Check(X=Previous[QueryIndex-1].Position.X);Check(Y=Previous[QueryIndex].Position.Y);Inc(QueryIndex);
 Count:=FaceCount;FillChar(Faces,SizeOf(Faces),0);
 for Q:=0 to FaceCount-1 do begin Faces[Q].Material:=Q mod 2;Faces[Q].Flag:=Q and 1<>0;
  for R:=0 to 3 do begin Faces[Q].UV[R].X:=Q*10+R;Faces[Q].UV[R].Y:=-Q*10-R;
   Faces[Q].UV2[R].X:=Q*20+R+0.5;Faces[Q].UV2[R].Y:=-Q*20-R-0.5;end;
 end;
end;
procedure SaveBody(RVA,Size:Integer);
var Q:Integer;
begin for Q:=0 to Size-1 do begin Positions[SavedCount]:=Pointer(Cardinal(Image)+RVA+Cardinal(Q));Saved[SavedCount]:=PByte(Positions[SavedCount])^;Inc(SavedCount);end;end;
procedure PrepareContext;
begin
 Vertices:=nil;Buckets:=nil;SetLength(Buckets,2);FillChar(ContextBuffer,SizeOf(ContextBuffer),$A5);
 Context:=TBuildContext94(@ContextBuffer[0]);PPointer(Cardinal(Context)+$1B8)^:=nil;Context.VertexCount:=0;
 PPointer(Cardinal(Context)+$1C0)^:=Pointer(Buckets);Context.BucketCount:=2;Context.Owner:=THeightField94(@FieldBuffer[0]);
 PPointer(@FieldBuffer[$AC])^:=@LibraryBuffer[0];PPointer(@LibraryBuffer[$34])^:=@MaterialsBuffer[0];
 Event:=Spy.Query;Method:=TMethod(Event);PPointer(Cardinal(Context)+$40)^:=Method.Code;PPointer(Cardinal(Context)+$44)^:=Method.Data;
 Move(ContextBuffer,ContextBefore,SizeOf(ContextBuffer));
end;
procedure CheckContextGuard;
var Q:Integer;
begin
 for Q:=Low(ContextBuffer)to High(ContextBuffer)do
  if not((Q>=$50)and(Q<$170))and not((Q>=$1B8)and(Q<$1C0))then Check(ContextBuffer[Q]=ContextBefore[Q]);
end;
procedure FillSource(var V:TSourceVertex;Seed:Integer);
begin V.Position.X:=Seed+0.25;V.Position.Y:=-Seed-0.5;V.Position.Z:=Seed*2+0.75;
 V.Color.X:=Seed+1;V.Color.Y:=Seed+2;V.Color.Z:=Seed+3;V.Color.W:=Seed+4;
 V.UV.X:=Seed+1000;V.UV.Y:=Seed+2000;V.Normal.X:=Seed+10;V.Normal.Y:=Seed+11;V.Normal.Z:=Seed+12;end;
procedure CheckVertex(const V:TVertex;const Input:TSourceVertex);
begin Check(V.Position.X=Input.Position.X);Check(V.Position.Y=Input.Position.Y);Check(V.Position.Z=Input.Position.Z);Check(V.Position.W=1);
 Check(CompareMem(@V.Color,@Input.Color,16));Check(CompareMem(@V.Normal,@Input.Normal,12));end;
procedure TestVertices;
begin
 PrepareContext;StackWords:=0;A:=Pointer(Context);C:=nil;
 for I:=0 to 319 do begin FillSource(Source,I-160);SourceBefore:=Source;B:=@Source;CallAt($41AB9C);Check(Context.VertexCount=I+1);Check(Pointer(Context.Vertices)=Pointer(Vertices));CheckVertex(Vertices[I],Source);Check(CompareMem(@Source,@SourceBefore,48));end;
 if Edited then begin Check(Length(Vertices)=325);Check(Grows=5);end else begin Check(Length(Vertices)=404);Check(Grows=4);end;
 for I:=0 to 319 do begin FillSource(Source,I-160);CheckVertex(Vertices[I],Source);end;
 CheckContextGuard;
end;
procedure TestStitch;
var Q,R,T,L,Rows,Steps,PerBucket,ExpectedCount:Integer;
begin
 for K:=0 to 3 do for Count:=0 to 3 do begin FaceCount:=K;PrepareContext;
  for Q:=0 to 4 do begin FillSource(Previous[Q],Q*10);FillSource(Current[Q],-Q*10);end;
  Move(Previous,PreviousBefore,SizeOf(Previous));Move(Current,CurrentBefore,SizeOf(Current));QueryIndex:=2;
  StackWords:=2;A:=@SectorBuffer[0];B:=Pointer(Count);C:=@Current[0];Arg1:=@Previous[0];Arg2:=Pointer(Context);Q:=Queries;
  Steps:=Count-1;if Steps<0 then Steps:=0;Rows:=Count;if Rows<1 then Rows:=1;
  CallAt($418824);Check(Queries=Q+Steps);Check(Context.VertexCount=Rows*2);
  Check(CompareMem(@Previous,@PreviousBefore,SizeOf(Previous)));Check(CompareMem(@Current,@CurrentBefore,SizeOf(Current)));
  for Q:=1 to Rows do begin CheckVertex(Vertices[(Q-1)*2],Previous[Q]);CheckVertex(Vertices[(Q-1)*2+1],Current[Q]);end;
  for Q:=0 to 1 do begin ExpectedCount:=0;for R:=0 to K-1 do if R mod 2=Q then Inc(ExpectedCount);ExpectedCount:=ExpectedCount*Steps;Check(Buckets[Q].Count=ExpectedCount);Check(Length(Buckets[Q].Quads)=ExpectedCount);end;
  for T:=0 to Steps-1 do for Q:=0 to K-1 do begin PerBucket:=0;for L:=0 to K-1 do if L mod 2=Q mod 2 then Inc(PerBucket);R:=T*PerBucket+Q div 2;
   Check(Buckets[Q mod 2].Quads[R].Indices[0]=T*2);Check(Buckets[Q mod 2].Quads[R].Indices[1]=T*2+2);Check(Buckets[Q mod 2].Quads[R].Indices[2]=T*2+3);Check(Buckets[Q mod 2].Quads[R].Indices[3]=T*2+1);
   for J:=0 to 3 do begin Check(Buckets[Q mod 2].Quads[R].UV[J].X=Q*10+J);Check(Buckets[Q mod 2].Quads[R].UV[J].Y=-Q*10-J);Check(Buckets[Q mod 2].Quads[R].UV2[J].X=Q*20+J+0.5);Check(Buckets[Q mod 2].Quads[R].UV2[J].Y=-Q*20-J-0.5);end;
  end;
  CheckContextGuard;
 end;
end;
procedure TestObjectPaths;
begin
 StackWords:=0;B:=nil;C:=nil;FillChar(GroupBuffer,SizeOf(GroupBuffer),$A5);A:=@GroupBuffer[0];CallAt($41A87C);Group:=TFaceGroup94(A);
 Check(Returned=A);Check(Group.Material=-1);Check(Group.DisplayList=nil);Check(Group.Sector=nil);
 for I:=Low(GroupBuffer)to High(GroupBuffer)do if(I<4)or(I>=16)then Check(GroupBuffer[I]=$A5);
 FillChar(SectorBuffer,SizeOf(SectorBuffer),$A5);FillChar(ListBuffer,SizeOf(ListBuffer),$A5);A:=@SectorBuffer[0];B:=nil;CallAt($418738);Sector:=TSector94(A);
 Check(Returned=A);Check(Sector.Groups=TNativeList94(@ListBuffer[0]));Check(not Sector.Groups.OwnsObjects);Check(Sector.DisplayList=nil);Check(Sector.Dirty);Check(Sector.Columns=0);Check(Sector.Rows=0);Check(Sector.Triangles=0);Check(Sector.VertexCount=0);Check(Sector.MinX=0);Check(Sector.MinY=0);Check(Sector.MaxX=0);Check(Sector.MaxY=0);
 for I:=Low(ListBuffer)to High(ListBuffer)do if I=$18 then Check(ListBuffer[I]=0)else Check(ListBuffer[I]=$A5);
 for I:=Low(SectorBuffer)to High(SectorBuffer)do if(I<4)or(I>=48)or((I>=$25)and(I<$28))then Check(SectorBuffer[I]=$A5);
 for ExpectedIndex:=0 to 2 do begin A:=Pointer(Sector);B:=Pointer(ExpectedIndex);CallAt($418808);Check(Returned=Pointer(Group));end;
 for I:=0 to 3 do begin
  case I of 0:HandleValue:=0;1:HandleValue:=$7FFFFFFF;2:HandleValue:=$80000000;else HandleValue:=$FFFFFFFF;end;
  FillChar(HandleBuffer,SizeOf(HandleBuffer),$A5);PCard(@HandleBuffer[8])^:=HandleValue;
  Sector.DisplayList:=nil;A:=Pointer(Sector);B:=nil;CallAt($41A85C);Check(Cardinal(Returned)=HandleValue);Check(Sector.DisplayList=TNativeDisplayList94(@HandleBuffer[0]));
  N:=Models;CallAt($41A85C);Check(Cardinal(Returned)=HandleValue);Check(Models=N);
 end;
end;
begin
 Edited:=ParamStr(2)='1';if Edited then Growth:=64 else Growth:=100;LoadOwnedImage;
 PatchEntry($006D50,@OnGrow);PatchEntry($0A225C,@OnVector);PatchEntry($025DDC,@OnMaterialCount);
 PatchEntry($49DD0C,@OnListCreate);PatchEntry($49DF30,@OnListGet);PatchEntry($0C05A4,@OnHandleCreate);
 SaveBody($418738,116);SaveBody($4187E4,36);SaveBody($418808,19);SaveBody($418824,252);SaveBody($41A85C,32);SaveBody($41A87C,49);SaveBody($41AA3C,349);SaveBody($41AB9C,183);SaveBody($41AC54,28);Check(SavedCount=1064);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Spy:=TCallbacks.Create;
 TestVertices;TestStitch;TestObjectPaths;
 for I:=0 to SavedCount-1 do Check(PByte(Positions[I])^=Saved[I]);
 Vertices:=nil;Buckets:=nil;Spy.Free;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"explicit_calls":',Calls,',"modeled_calls":',Models,',"array_growths":',Grows,',"face_queries":',Queries,',"entry_executed":false,"game_executed":false}');
end.
'''
def program():
 p=loader.PROGRAM;helpers=p[p.index('function U16'):p.index('function OnReadInteger')];relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')];image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+'\nend;\n'
 return HEADER.replace('procedure Invoke;',helpers+relocation+image+'procedure Invoke;',1)
def run(project,cfg,images):
 directory=project/build.UNIT;(directory/'Sector94Mapped.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Sector94Mapped.dpr',output_image='Sector94Mapped.exe');build.base.carrier_compile.compile_carrier(project,settings);results=[]
 for path,flag in images:
  result=subprocess.run([str(directory/'build/Sector94Mapped.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
 return dict(images=results,installed_bodies_exercised=8,installed_entry_patches=0,modeled_native_entries=[0x406d50,0x4a225c,0x425ddc,0x89dd0c,0x89df30,0x4c05a4],scope='Eight actual installed bodies from each complete EXE:320 vertex appends including array growth,all old/input vertices preserved,16 stitch cases with counts0..3 and face counts0..3, exact quad/UV layout and initial pair even for Count0, constructor initialization with DL0, group getter and lazy list handles including32-bit sign edges. All1064 selected code bytes stay unchanged; SP/FS/nonvolatile registers and borrowed-context/object/list guards checked. Six explicit native models own host arrays/list/handle storage, plus explicit face callback. Constructor allocation DL1, AddGroup owning allocation, real engine ownership/destruction, OpenGL renderer and PE entry are not exercised.')
