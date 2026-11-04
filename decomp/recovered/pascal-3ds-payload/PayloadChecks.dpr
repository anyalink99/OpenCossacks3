program PayloadChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3Payload3DS,C3PayloadMemory;
const ExpectedBoxNames=6;
type
 POwnedString=^AnsiString;
 PByteArray=^TByteArray;TByteArray=array[0..65535]of Byte;
 PPointerArray=^TPointerArray;TPointerArray=array[0..1]of Pointer;
 PTrackView=^TTrackView;
 TTrackView=record Header:TTrackHeader3DS;Keys:PKeyHeaderList;Values:Pointer;end;
var Checks:Integer;R:TFile3DSPayload;S:TMemoryStream;C,LeftGuard,RightGuard:TChunk3DS;CP:PChunk3DS;
procedure Check(Value:Boolean;const Why:String);
begin Inc(Checks);if not Value then raise Exception.Create(IntToStr(Checks)+': '+Why);end;
procedure B(Value:Byte);begin S.WriteBuffer(Value,1);end;
procedure W(Value:Word);begin S.WriteBuffer(Value,2);end;
procedure D(Value:Cardinal);begin S.WriteBuffer(Value,4);end;
procedure F(Value:Single);begin S.WriteBuffer(Value,4);end;
procedure Z(const Value:String);
begin if Length(Value)>0 then S.WriteBuffer(Value[1],Length(Value));B(0);end;
procedure Start(Tag:Word);
begin
 Check(C.Data.Dummy=nil,'previous payload released');S.Clear;FillChar(C,SizeOf(C),0);
 C.Tag:=Tag;C.Sibling:=@LeftGuard;C.Children:=@RightGuard;
 W(Tag);D(0);
end;
procedure Decode;
var Tag:Word;Size:Cardinal;
begin
 C.Size:=S.Size;Tag:=C.Tag;Size:=C.Size;S.Position:=0;R.ReadChunkData(@C);
 Check((C.Tag=Tag)and(C.Size=Size)and(C.Position=0),'decoder header canary');
 Check((C.Sibling=@LeftGuard)and(C.Children=@RightGuard),'decoder tree canaries');
end;
procedure Release;
var I:Integer;
begin
 { All storage is owned by these fixtures. Explicitly finalize their managed
   values before the original RAW release policy; this is not an engine fix. }
 if C.Data.Dummy<>nil then case C.Tag of
  MAT_MAPNAME,BIT_MAP,VIEW_CAMERA,MAT_NAME,NAMED_OBJECT,PROC_NAME,DL_EXCLUDE,
  DL_SPOT_PROJECTOR,XDATA_APPNAME,XDATA_STRING,INSTANCE_NAME,PARENT_NAME:
   Finalize(POwnedString(C.Data.Dummy)^);
  MSH_MAT_GROUP:Finalize(C.Data.MshMatGroup^);
  MSH_BOXMAP:Finalize(C.Data.MshBoxmap^);
  NODE_HDR:Finalize(C.Data.NodeHdr^);
  KFHDR:Finalize(C.Data.KFHdr^);
  VIEWPORT_DATA,VIEWPORT_DATA_3:Finalize(C.Data.ViewportData^);
  MORPH_TRACK_TAG:if C.Data.MorphTrackTag.MorphList<>nil then
   for I:=0 to C.Data.MorphTrackTag.TrackHdr.KeyCount-1 do Finalize(C.Data.MorphTrackTag.MorphList[I]);
 end;
 CP:=@C;C3PayloadMemory.FreeChunkData(CP);
 Check((CP=@C)and(C.Data.Dummy=nil),'release clears data only');
 Check((C.Sibling=@LeftGuard)and(C.Children=@RightGuard),'release preserves chunk/tree');
 C3PayloadMemory.FreeChunkData(CP);Check(C.Data.Dummy=nil,'empty release is idempotent');
end;

procedure Layouts;
var Track:TTrackView;Node:TNodeHdr;Texture:TMeshTextureInfo;
begin
 Check(SizeOf(Pointer)=4,'x86 pointers');Check(R.InstanceSize=64,'reader inherits native64-byte view');
 Check(Cardinal(@R.FStream)-Cardinal(R)=28,'native stream field');Check(SizeOf(C)=24,'chunk width');
 Check(SizeOf(TTrackHeader3DS)=16,'track record padded width');Check(SizeOf(TKeyHeader3DS)=28,'key header width');
 Check(SizeOf(TPosTrackTag)=24,'position track');Check(SizeOf(TColTrackTag)=24,'color track');
 Check(SizeOf(TRotTrackTag)=24,'rotation track');Check(SizeOf(TMorphTrackTag)=24,'morph track');
 Check(SizeOf(THideTrackTag)=20,'hide track has no value pointer');
 Check(Cardinal(@Track.Keys)-Cardinal(@Track)=16,'key array field offset');
 Check(Cardinal(@Track.Values)-Cardinal(@Track)=20,'value array field offset');
 Check(SizeOf(Node)=12,'managed node header width');Check(Cardinal(@Node.ParentIndex)-Cardinal(@Node)=8,'node parent offset');
 Check(SizeOf(Texture)=88,'mesh texture info ABI');Check(Cardinal(@Texture.IconPos)-Cardinal(@Texture)=12,'texture point offset');
end;

procedure Scalars;
const IntTags:array[0..3]of Word=(M3D_VERSION,MESH_VERSION,SHADOW_RANGE,KFCURTIME);
      FloatTags:array[0..15]of Word=(FLOAT_PERCENTAGE,MASTER_SCALE,LO_SHADOW_BIAS,SHADOW_FILTER,HI_SHADOW_BIAS,RAY_BIAS,V_GRADIENT,MAT_WIRESIZE,MAT_MAP_TEXBLUR,MAT_MAP_USCALE,MAT_MAP_VSCALE,MAT_MAP_UOFFSET,MAT_MAP_VOFFSET,MAT_MAP_ANG,DL_MULTIPLIER,MORPH_SMOOTH);
      ShortTags:array[0..5]of Word=(INT_PERCENTAGE,SHADOW_MAP_SIZE,SHADOW_SAMPLES,MAT_SHADING,MAT_BUMP_PERCENT,NODE_ID);
var I:Integer;Value:Single;
begin
 for I:=Low(IntTags)to High(IntTags)do begin
  Start(IntTags[I]);D($FEDCBA98);Decode;Check(PCardinal(C.Data.Dummy)^=$FEDCBA98,'integer wire value');Check(S.Position=10,'integer wire size');Release;
 end;
 for I:=Low(FloatTags)to High(FloatTags)do begin
  Start(FloatTags[I]);Value:=I+0.25;F(Value);Decode;Check(PSingle(C.Data.Dummy)^=Value,'single wire value');Check(S.Position=10,'single wire size');Release;
 end;
 for I:=Low(ShortTags)to High(ShortTags)do begin
  Start(ShortTags[I]);W($FEDC);Decode;Check(PSmallInt(C.Data.Dummy)^=-292,'signed short wire value');Check(S.Position=8,'short wire size');Release;
 end;
 Start(MAT_MAP_TILING);W($FEDC);Decode;Check(PWord(C.Data.Dummy)^=$FEDC,'unsigned tiling flags');Release;
 Start(MESH_COLOR);B(237);Decode;Check(PByte(C.Data.Dummy)^=237,'mesh color byte');Release;
 for I:=0 to 255 do begin
  Start(COLOR_24);B(I);B(255-I);B(I xor $55);Decode;
  Check((C.Data.Color24.Red=I)and(C.Data.Color24.Green=255-I)and(C.Data.Color24.Blue=I xor $55),'RGB byte channels');Release;
 end;
 Start(COLOR_F);F(-1.25);F(2.5);F(3.75);Decode;
 Check((C.Data.ColorF.Red=-1.25)and(C.Data.ColorF.Green=2.5)and(C.Data.ColorF.Blue=3.75),'float RGB fields');Release;
 Start(LIN_COLOR_F);F(4.25);F(-5.5);F(6.75);Decode;Check(C.Data.LinColorF.Green=-5.5,'linear float RGB');Release;
 Start(LIN_COLOR_24);B(4);B(5);B(6);Decode;Check(C.Data.LinColor24.Blue=6,'linear byte RGB');Release;
end;

procedure StringsAndPolicy;
const Tags:array[0..10]of Word=(MAT_MAPNAME,BIT_MAP,VIEW_CAMERA,MAT_NAME,NAMED_OBJECT,PROC_NAME,DL_EXCLUDE,DL_SPOT_PROJECTOR,XDATA_APPNAME,XDATA_STRING,INSTANCE_NAME);
var I,J:Integer;Text,Kept,Adopted:String;Data:Pointer;Before:Integer;
begin
 for I:=Low(Tags)to High(Tags)do begin
  Text:='payload-'+IntToStr(I);Start(Tags[I]);Z(Text);Decode;
  Check(POwnedString(C.Data.Dummy)^=Text,'managed string payload');Check(S.Position=S.Size,'string terminator consumed');
  Data:=C.Data.Dummy;S.Position:=1;R.FStream:=nil;R.ReadChunkData(@C);R.FStream:=S;
  Check((Data=C.Data.Dummy)and(S.Position=1)and(POwnedString(Data)^=Text),'cached payload avoids stream access');Release;
 end;
 Start(PARENT_NAME);Z('ignored-on-wire');Decode;Check((C.Data.Dummy=nil)and(S.Position=6),'parent-name tag is generated state, not decoded wire data');Release;
 Start(MAT_NAME);Z('owned-string-lifetime');Decode;Kept:=C.Data.MatName^;
 Before:=PInteger(Cardinal(Pointer(Kept))-8)^;Check(Before=2,'owned D7 string refcount');
 CP:=@C;C3PayloadMemory.FreeChunkData(CP);
 Check((C.Data.Dummy=nil)and(Kept='owned-string-lifetime'),'raw release preserves separately retained string');
 Check(PInteger(Cardinal(Pointer(Kept))-8)^=Before,'original raw release does not finalize managed field');
 { Adopt the stranded fixture-owned reference, without increasing its count,
   and release both references. No native object or borrowed view is finalized. }
 Pointer(Adopted):=Pointer(Kept);Adopted:='';Kept:='';
 Start(MSH_BOXMAP);for I:=0 to 5 do Z('face'+IntToStr(I));Decode;
 for I:=0 to 5 do if I<ExpectedBoxNames then Check(C.Data.MshBoxmap[I]='face'+IntToStr(I),'box face name')else Check(C.Data.MshBoxmap[I]='','unread box face remains zero initialized');
 Check(S.Position=6+ExpectedBoxNames*6,'editable box-map wire count');Release;
 Start(NODE_HDR);Z('object');W($1234);W($ABCD);W($FFFE);Decode;
 Check((C.Data.NodeHdr.ObjName='object')and(C.Data.NodeHdr.Flags1=$1234)and(C.Data.NodeHdr.Flags2=$ABCD)and(C.Data.NodeHdr.ParentIndex=-2),'node managed name and packed wire flags');Release;
 Start(KFHDR);W(5);Z('scene');D(1234);Decode;
 Check((C.Data.KFHdr.Revision=5)and(C.Data.KFHdr.Filename='scene')and(C.Data.KFHdr.AnimLength=1234),'keyframer managed header');Release;
end;

procedure Geometry;
var I,J:Integer;
begin
 Start(POINT_ARRAY);W(3);for I:=0 to 8 do F(I+0.5);Decode;
 Check(C.Data.PointArray.Vertices=3,'vertex count');
 for I:=0 to 2 do begin
  Check(C.Data.PointArray.PointList[I].X=3*I+0.5,'vertex X');Check(C.Data.PointArray.PointList[I].Y=3*I+1.5,'vertex Y');Check(C.Data.PointArray.PointList[I].Z=3*I+2.5,'vertex Z');
 end;Check(S.Position=44,'vertex wire size');Release;
 Start(POINT_ARRAY);W(0);Decode;Check((C.Data.PointArray.Vertices=0)and(C.Data.PointArray.PointList=nil),'empty vertex array');Release;
 Start(POINT_FLAG_ARRAY);W(4);for I:=0 to 3 do W($1000+I);Decode;
 for I:=0 to 3 do Check(C.Data.PointFlagArray.FlagList[I]=$1000+I,'per-vertex word flags');Release;
 Start(FACE_ARRAY);W(2);for I:=0 to 7 do W(I+1);Decode;
 Check((C.Data.FaceArray.Faces=2)and(C.Data.FaceArray.FaceList[0].V1=1)and(C.Data.FaceArray.FaceList[1].Flag=8),'eight-byte face records');Release;
 Start(MSH_MAT_GROUP);Z('stone');W(2);W(3);W(7);Decode;
 Check((C.Data.MshMatGroup.MatName='stone')and(C.Data.MshMatGroup.Faces=2)and(C.Data.MshMatGroup.FaceList[1]=7),'material-face group');Release;
 Start(MSH_MAT_GROUP);Z('empty');W(0);Decode;Check(C.Data.MshMatGroup.FaceList=nil,'empty material group buffer');Release;
 Start(TEX_VERTS);W(2);F(0.25);F(0.5);F(-1.25);F(3.5);Decode;
 Check((C.Data.TexVerts.NumCoords=2)and(C.Data.TexVerts.TextVertList[1].U=-1.25)and(C.Data.TexVerts.TextVertList[0].V=0.5),'UV float pairs');Release;
 Start(SMOOTH_GROUP);D(1);D($80000000);D($FFFFFFFF);Decode;
 Check((C.Data.SmoothGroup.Groups=3)and(C.Data.SmoothGroup.GroupList[1]=$80000000),'smoothing groups');Release;
 Start(SMOOTH_GROUP);D(17);B(99);Decode;Check((C.Data.SmoothGroup.Groups=1)and(S.Position=10),'smoothing trailing byte remains unread');Release;
 Start(MESH_MATRIX);for I:=0 to 11 do F(I-3.5);Decode;
 for I:=0 to 11 do Check(C.Data.MeshMatrix[I]=I-3.5,'matrix order');Release;
 Start(MESH_TEXTURE_INFO);W(2);F(1.25);F(2.5);F(3);F(4);F(5);F(6);
 for I:=0 to 11 do F(10+I);F(30);F(31);F(32);Decode;
 Check((C.Data.MeshTextureInfo.MapType=2)and(C.Data.MeshTextureInfo.XTiling=1.25)and(C.Data.MeshTextureInfo.IconPos.Y=4)and(C.Data.MeshTextureInfo.XMatrix[11]=21)and(C.Data.MeshTextureInfo.CylIconHeight=32),'mesh texture-info offsets');Release;
end;

procedure CompoundAndRaw;
var I:Integer;
begin
 Start(O_CONSTS);F(1);F(2);F(3);Decode;Check(C.Data.OConsts.Z=3,'construction axis');Release;
 Start(N_DIRECT_LIGHT);F(4);F(5);F(6);Decode;Check(C.Data.NDirectLight.Y=5,'light position');Release;
 Start(DL_SPOTLIGHT);for I:=1 to 5 do F(I);Decode;Check((C.Data.DlSpotlight.SpotLightTarg.Z=3)and(C.Data.DlSpotlight.HotspotAngle=4)and(C.Data.DlSpotlight.FalloffAngle=5),'spot target and angles');Release;
 Start(DL_LOCAL_SHADOW2);F(2.5);F(3.5);W(257);Decode;Check((C.Data.DlLocalShadow2.LocalShadowBias=2.5)and(C.Data.DlLocalShadow2.LocalShadowFilter=3.5)and(C.Data.DlLocalShadow2.LocalShadowMapSize=257),'shadow packed wire fields');Release;
 Start(N_CAMERA);for I:=1 to 8 do F(I);Decode;Check((C.Data.NCamera.CameraPos.X=1)and(C.Data.NCamera.TargetPos.Z=6)and(C.Data.NCamera.CameraBank=7)and(C.Data.NCamera.CameraFocalLength=8),'camera fields');Release;
 Start(CAM_RANGES);F(0.25);F(1000);Decode;Check((C.Data.CamRanges.NearPlane=0.25)and(C.Data.CamRanges.FarPlane=1000),'camera ranges');Release;
 Start(BOUNDBOX);for I:=1 to 6 do F(I);Decode;Check((C.Data.BoundBox.Min.Z=3)and(C.Data.BoundBox.Max.X=4),'bounding box');Release;
 Start(KFSEG);D(10);D(100);Decode;Check((C.Data.KFSeg.First=10)and(C.Data.KFSeg.Last=100),'keyframe segment');Release;
 Start(MAT_ACUBIC);B(1);B(2);W(3);D(64);D(5);Decode;
 Check((C.Data.MatAcubic.ShadeLevel=1)and(C.Data.MatAcubic.AntiAlias=2)and(C.Data.MatAcubic.Flags=3)and(C.Data.MatAcubic.MapSize=64)and(C.Data.MatAcubic.FrameInterval=5),'reflection map wire widths');Release;
 Start(PROC_DATA);for I:=0 to 12 do B(I xor $A5);Decode;
 Check(C.Data.IpasData.Size=13,'procedural blob size');for I:=0 to 12 do Check(PByteArray(C.Data.IpasData.Data)[I]=I xor $A5,'procedural blob content');Release;
 Start(XDATA_ENTRY);for I:=0 to 8 do B(I+20);Decode;
 Check(C.Data.XDataEntry.Size=9,'xdata entry length');for I:=0 to 8 do Check(PByteArray(C.Data.XDataEntry.Data)[I]=I+20,'xdata entry bytes');Release;
 Start($FFFF);for I:=0 to 16 do B(I+50);Decode;
 for I:=0 to 16 do Check(PByteArray(C.Data.Dummy)[I]=I+50,'unknown raw fallback');Release;
 Start($FFFF);Decode;Check((C.Data.Dummy=nil)and(S.Position=6),'unknown empty fallback');Release;
 Start(M3DMAGIC);D($12345678);Decode;Check((C.Data.Dummy=nil)and(S.Position=6),'container children are not data');Release;
end;

procedure Tracks;
const Tags:array[0..9]of Word=(POS_TRACK_TAG,COL_TRACK_TAG,ROT_TRACK_TAG,SCL_TRACK_TAG,MORPH_TRACK_TAG,FOV_TRACK_TAG,ROLL_TRACK_TAG,HOT_TRACK_TAG,FALL_TRACK_TAG,HIDE_TRACK_TAG);
var Kind,Count,I,J,Mask:Integer;V:PTrackView;Vec:PPointList;Rot:PKFRotKeyList;Floats:PSingleList;Morph:PKFMorphKeyList;Expected:Single;
begin
 for Kind:=Low(Tags)to High(Tags)do for Count:=0 to 3 do for Mask:=0 to 1 do begin
  Start(Tags[Kind]);W($4321);D(11);D(22);D(Count);
  for I:=0 to Count-1 do begin
   D(100+I);if Mask=0 then W(0)else begin W(31);for J:=0 to 4 do F(J+0.25);end;
   case Kind of
    0,1,3:begin F(I+1);F(I+2);F(I+3);end;
    2:begin F(I+0.5);F(I+1);F(I+2);F(I+3);end;
    4:Z('morph'+IntToStr(I));
    5,6,7,8:F(I+45.5);
   end;
  end;
  Decode;V:=C.Data.Dummy;
  Check((V.Header.Flags=$4321)and(V.Header.nu1=11)and(V.Header.nu2=22)and(V.Header.KeyCount=Count),'track header fields');
  Check((V.Keys<>nil)=(Count>0),'key buffer ownership');
  for I:=0 to Count-1 do begin
   Check((V.Keys[I].Time=100+I)and(V.Keys[I].RFlags=Mask*31),'per-key time/flags');
   if Mask=0 then Expected:=0 else Expected:=0.25;Check(V.Keys[I].Tension=Expected,'optional key default/tension');
   case Kind of
    0,1,3:begin Vec:=V.Values;Check((Vec[I].X=I+1)and(Vec[I].Y=I+2)and(Vec[I].Z=I+3),'track vector values');end;
    2:begin Rot:=V.Values;Check((Rot[I].Angle=I+0.5)and(Rot[I].Z=I+3),'rotation angle/vector');end;
    4:begin Morph:=V.Values;Check(Morph[I]='morph'+IntToStr(I),'morph managed string');end;
    5,6,7,8:begin Floats:=V.Values;Check(Floats[I]=I+45.5,'scalar animation channel');end;
   end;
  end;
  if Kind<>9 then Check((V.Values<>nil)=(Count>0),'track value buffer ownership');
  Check(S.Position=S.Size,'track payload byte consumption');Release;
 end;
end;

procedure ShortRead;
var Raised:Boolean;Data:Pointer;
begin
 Start(COLOR_F);F(1.25);B(0);C.Size:=18;S.Position:=0;Raised:=False;
 try R.ReadChunkData(@C);except on E:EReadError do Raised:=True;end;
 Check(Raised,'truncated payload propagates stream error');Check(C.Data.Dummy<>nil,'original partial cache remains allocated');
 Check(C.Data.ColorF.Red=1.25,'partial decoded field retained');
 Data:=C.Data.Dummy;S.Position:=1;R.ReadChunkData(@C);
 Check((C.Data.Dummy=Data)and(S.Position=1),'partial cached payload does not retry');Release;
end;

procedure SyntheticFile;
var Obj,Mesh,Points,Faces:PChunk3DS;
 procedure H(Tag:Word;Size:Cardinal);begin W(Tag);D(Size);end;
begin
 Check(C.Data.Dummy=nil,'standalone payloads released');S.Clear;
 H($4D4D,83);H($4000,77);Z('mesh');H($4100,66);
 H($4110,44);W(3);F(0);F(0);F(0);F(1);F(0);F(0);F(0);F(1);F(0);
 H($4120,16);W(1);W(0);W(1);W(2);W(7);S.Position:=0;
 ReadChunkHook:=DecodePayload;
 try
  R.LoadFromStream(S);Obj:=R.FDatabase.TopChunk.Children;Mesh:=Obj.Children;
  Points:=Mesh.Children;Faces:=Points.Sibling;
  Check((Obj.Tag=$4000)and(Mesh.Tag=$4100)and(Points.Position=23)and(Faces.Position=67),'support47 tree positions');
  Check((Points.Data.Dummy=nil)and(Faces.Data.Dummy=nil),'tree is initially lazy');
  TFile3DS(R).ReadChunkData(Points);TFile3DS(R).ReadChunkData(Faces);
  Check((Points.Data.PointArray.Vertices=3)and(Points.Data.PointArray.PointList[1].X=1)and(Points.Data.PointArray.PointList[2].Y=1),'real decoder through parent native boundary hook');
  Check((Faces.Data.FaceArray.Faces=1)and(Faces.Data.FaceArray.FaceList[0].V3=2)and(Faces.Data.FaceArray.FaceList[0].Flag=7),'lazy face payload through support API');
  C3PayloadMemory.FreeChunkData(Points);C3PayloadMemory.FreeChunkData(Faces);
  Check((Points.Data.Dummy=nil)and(Faces.Data.Dummy=nil),'source payload release before modeled tree release');
 finally ReadChunkHook:=nil;R.ClearLists;end;
end;

begin
 R:=TFile3DSPayload.Create;S:=TMemoryStream.Create;R.FStream:=S;
 try
  try Layouts;Scalars;StringsAndPolicy;Geometry;CompoundAndRaw;Tracks;ShortRead;SyntheticFile;WriteLn('checks ',Checks);
  except on E:Exception do begin WriteLn('after ',Checks,' checks: ',E.ClassName,': ',E.Message);Halt(1);end;end;
 finally if C.Data.Dummy<>nil then Release;R.Free;S.Free;end;
end.
