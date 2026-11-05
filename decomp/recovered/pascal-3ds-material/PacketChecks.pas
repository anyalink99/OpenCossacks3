unit PacketChecks;
{ Owned predecoded chunk fixtures. Reader/find/free callbacks are explicit
  models; no game files, decoder-input fuzzing or GPU operations occur here. }
{$C-}{$R-}
interface
procedure RunPacketChecks(var Count:Integer);
implementation
uses Classes,SysUtils,C3MaterialPacket,C3File3DS,C3Types3DS,C3Const3DS,C3Utils3DS;
type PCount=^Integer;PBitmap=^TBitmap3DS;
var Counter:PCount;FailTag:Word;
procedure Check(Value:Boolean);begin Inc(Counter^);if not Value then raise Exception.Create('packet check '+IntToStr(Counter^));end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
procedure ReadPrepared(Source:TFile3DS;Chunk:PChunk3DS);
begin if Chunk.Tag=FailTag then raise EAbort.Create('explicit read fault');if Chunk.Data.Dummy=nil then raise Exception.Create('Missing fixture payload');end;
function Node(Tag:Word;Size:Integer=0):PChunk3DS;
begin InitChunk(Result);Result.Tag:=Tag;if Size>0 then begin GetMem(Result.Data.Dummy,Size);FillChar(Result.Data.Dummy^,Size,0);end;end;
function WordNode(Tag,Value:Word):PChunk3DS;begin Result:=Node(Tag,4);PWord(Result.Data.Dummy)^:=Value;end;
function FloatNode(Tag:Word;Value:Single):PChunk3DS;begin Result:=Node(Tag,4);PSingle(Result.Data.Dummy)^:=Value;end;
function StringNode(Tag:Word):PChunk3DS;
begin Result:=Node(Tag,4);PString(Result.Data.Dummy)^:='fixture-material';end;
function ColorNode(Tag:Word):PChunk3DS;
begin Result:=Node(Tag,3);Result.Data.Color24.Red:=51;Result.Data.Color24.Green:=102;Result.Data.Color24.Blue:=153;end;
procedure MapPointers(var M:TMaterial3DS;var Maps:array of PBitmap);
begin
 Maps[0]:=@M.Texture.Map;Maps[1]:=@M.Texture.Mask;Maps[2]:=@M.Texture2.Map;Maps[3]:=@M.Texture2.Mask;
 Maps[4]:=@M.Opacity.Map;Maps[5]:=@M.Opacity.Mask;Maps[6]:=@M.Bump.Map;Maps[7]:=@M.Bump.Mask;
 Maps[8]:=@M.SpecMap.Map;Maps[9]:=@M.SpecMap.Mask;Maps[10]:=@M.ShinMap.Map;Maps[11]:=@M.ShinMap.Mask;
 Maps[12]:=@M.IllumMap.Map;Maps[13]:=@M.IllumMap.Mask;Maps[14]:=@M.Reflect.Map;Maps[15]:=@M.Reflect.Mask;
end;
procedure Defaults;
var M:TMaterial3DS;Maps:array[0..15]of PBitmap;I:Integer;
begin
 InitMaterial(M);MapPointers(M,Maps);Check(SizeOf(M)=2020);Check(SizeOf(TBitmap3DS)=120);Check(M.Name='');Check(M.Shading=stPhong);Equal(M.WireSize,1);Check(M.Reflect.AutoMap.Size=100);Check(M.Reflect.AutoMap.nthFrame=1);
 for I:=0 to 15 do begin Check(Maps[I].Name='');Check(Maps[I].Data=nil);Equal(Maps[I].UScale,1);Equal(Maps[I].VScale,1);Equal(Maps[I].Tint2.R,1);Equal(Maps[I].Tint2.G,1);Equal(Maps[I].Tint2.B,1);Equal(Maps[I].RedTint.R,1);Equal(Maps[I].GreenTint.G,1);Equal(Maps[I].BlueTint.B,1);end;
end;
procedure Percentages(F:TFile3DS);
var Root,N:PChunk3DS;I:Integer;
begin
 Root:=Node(MAT_SHININESS);Equal(ReadPercentageChunk(F,Root),0);ReleaseChunk(Root);
 for I:=0 to 100 do begin
  Root:=Node(MAT_SHININESS);AddChild(Root,WordNode(INT_PERCENTAGE,I));AddChild(Root,FloatNode(FLOAT_PERCENTAGE,0.99));
  Equal(ReadPercentageChunk(F,Root),I/100);Check(Root.Children.Data.Dummy=nil);ReleaseChunk(Root);
  Root:=Node(MAT_SHININESS);N:=FloatNode(FLOAT_PERCENTAGE,I/100);AddChild(Root,N);Equal(ReadPercentageChunk(F,Root),I/100);Check(N.Data.Dummy=nil);ReleaseChunk(Root);
 end;
end;
procedure BitmapCases(F:TFile3DS);
const ColorTags:array[0..4]of Word=(MAT_MAP_COL1,MAT_MAP_COL2,MAT_MAP_RCOL,MAT_MAP_GCOL,MAT_MAP_BCOL);
var Root,N:PChunk3DS;B:TBitmap3DS;I,J:Integer;Colors:array[0..4]of PFColor3DS;
begin
 for I:=0 to 255 do begin
  InitBitmap(B);Root:=Node(MAT_TEXMAP);AddChild(Root,WordNode(MAT_MAP_TILING,I));
  GetBitmapChunk(F,Root,B);
  if(I and TEX_DECAL)=0 then Check(B.Tiling=ttTile)else if(I and TEX_NOWRAP)<>0 then Check(B.Tiling=ttDecal)else Check(B.Tiling=ttBoth);
  Check(B.IgnoreAlpha=((I and TEX_DONT_USE_ALPHA)<>0));Check(B.Mirror=((I and TEX_MIRROR)<>0));Check(B.Negative=((I and TEX_INVERT)<>0));
  if(I and TEX_SAT)<>0 then Check(B.Filter=ftSummedArea)else Check(B.Filter=ftPyramidal);
  if(I and TEX_TINT)<>0 then begin if(I and TEX_ALPHA_SOURCE)<>0 then Check(B.Source=ttAlphaTint)else Check(B.Source=ttRGBLumaTint);end
  else if(I and TEX_RGB_TINT)<>0 then Check(B.Source=ttRGBTint)else if(I and TEX_ALPHA_SOURCE)<>0 then Check(B.Source=ttAlpha)else Check(B.Source=ttRGB);
  ReleaseChunk(Root);
 end;
 InitBitmap(B);Root:=Node(MAT_TEXMAP);AddChild(Root,StringNode(MAT_MAPNAME));AddChild(Root,WordNode(INT_PERCENTAGE,25));AddChild(Root,FloatNode(FLOAT_PERCENTAGE,0.75));
 AddChild(Root,FloatNode(MAT_MAP_USCALE,2));AddChild(Root,FloatNode(MAT_MAP_VSCALE,3));AddChild(Root,FloatNode(MAT_MAP_UOFFSET,4));AddChild(Root,FloatNode(MAT_MAP_VOFFSET,5));AddChild(Root,FloatNode(MAT_MAP_ANG,6));AddChild(Root,FloatNode(MAT_MAP_TEXBLUR,0.4));
 for I:=0 to 4 do AddChild(Root,ColorNode(ColorTags[I]));AddChild(Root,Node(MAT_BUMP_PERCENT));AddChild(Root,Node($FFFF));
 GetBitmapChunk(F,Root,B);Check(B.Name='fixture-material');Equal(B.Percent,0.75);Equal(B.UScale,2);Equal(B.VScale,3);Equal(B.UOffset,4);Equal(B.VOffset,5);Equal(B.Rotation,6);Equal(B.Blur,0.4);
 Colors[0]:=@B.Tint1;Colors[1]:=@B.Tint2;Colors[2]:=@B.RedTint;Colors[3]:=@B.GreenTint;Colors[4]:=@B.BlueTint;
 for I:=0 to 4 do begin Equal(Colors[I].R,0.2);Equal(Colors[I].G,0.4);Equal(Colors[I].B,0.6);end;
 N:=Root.Children;J:=0;while N<>nil do begin Check(N.Data.Dummy=nil);Inc(J);N:=N.Sibling;end;Check(J=16);ReleaseChunk(Root);
end;
procedure MaterialCases(F:TFile3DS);
const MapTags:array[0..15]of Word=(MAT_TEXMAP,MAT_TEXMASK,MAT_TEX2MAP,MAT_TEX2MASK,MAT_OPACMAP,MAT_OPACMASK,MAT_BUMPMAP,MAT_BUMPMASK,MAT_SPECMAP,MAT_SPECMASK,MAT_SHINMAP,MAT_SHINMASK,MAT_SELFIMAP,MAT_SELFIMASK,MAT_REFLMAP,MAT_REFLMASK);
 DataTags:array[0..14]of Word=(MAT_SXP_TEXT_DATA,MAT_SXP_TEXT_MASKDATA,MAT_SXP_TEXT2_DATA,MAT_SXP_TEXT2_MASKDATA,MAT_SXP_OPAC_DATA,MAT_SXP_OPAC_MASKDATA,MAT_SXP_REFL_MASKDATA,MAT_SXP_BUMP_DATA,MAT_SXP_BUMP_MASKDATA,MAT_SXP_SPEC_DATA,MAT_SXP_SPEC_MASKDATA,MAT_SXP_SHIN_DATA,MAT_SXP_SHIN_MASKDATA,MAT_SXP_SELFI_DATA,MAT_SXP_SELFI_MASKDATA);
 DataIndex:array[0..14]of Integer=(0,1,2,3,4,5,15,6,7,8,9,10,11,12,13);
 ScalarTags:array[0..5]of Word=(MAT_SHININESS,MAT_SHIN2PCT,MAT_REFBLUR,MAT_TRANSPARENCY,MAT_XPFALL,MAT_SELF_ILPCT);
var Root,N,Color:PChunk3DS;M:TMaterial3DS;Maps:array[0..15]of PBitmap;Buffers:array[0..14]of Pointer;I:Integer;Raised:Boolean;
begin
 Root:=Node(MAT_ENTRY);M:=ReadMatEntryChunk(F,Root);Check(M.Name='');Check(M.Shading=stPhong);ReleaseChunk(Root);Finalize(M);FillChar(M,SizeOf(M),0);
 Root:=Node(MAT_ENTRY);AddChild(Root,StringNode(MAT_NAME));
 for I:=0 to 5 do begin N:=Node(ScalarTags[I]);AddChild(N,WordNode(INT_PERCENTAGE,20+I));AddChild(Root,N);end;
 for I:=0 to 2 do begin
  N:=Node(MAT_AMBIENT+I*$10);AddChild(N,ColorNode(COLOR_24));Color:=Node(COLOR_F,12);Color.Data.ColorF.Red:=0.7;Color.Data.ColorF.Green:=0.8;Color.Data.ColorF.Blue:=0.9;AddChild(N,Color);AddChild(N,ColorNode(LIN_COLOR_24));AddChild(Root,N);
 end;
 for I:=0 to 15 do begin N:=Node(MapTags[I]);AddChild(N,StringNode(MAT_MAPNAME));if I=6 then AddChild(N,WordNode(MAT_BUMP_PERCENT,73));AddChild(Root,N);end;
 for I:=0 to 14 do begin N:=Node(DataTags[I],SizeOf(TIpasData));GetMem(Buffers[I],4);PInteger(Buffers[I])^:=I+123;N.Data.IpasData.Size:=4;N.Data.IpasData.Data:=Buffers[I];AddChild(Root,N);end;
 AddChild(Root,Node(MAT_WIRE));AddChild(Root,Node(MAT_WIREABS));AddChild(Root,Node(MAT_XPFALLIN));AddChild(Root,FloatNode(MAT_WIRESIZE,2.5));
 AddChild(Root,Node(MAT_USE_XPFALL));AddChild(Root,Node(MAT_USE_REFBLUR));AddChild(Root,Node(MAT_SELF_ILLUM));AddChild(Root,Node(MAT_TWO_SIDE));AddChild(Root,Node(MAT_ADDITIVE));AddChild(Root,WordNode(MAT_SHADING,3));AddChild(Root,Node(MAT_FACEMAP));AddChild(Root,Node(MAT_PHONGSOFT));
 N:=Node(MAT_ACUBIC,SizeOf(TMatAcubic));N.Data.MatAcubic.Flags:=ACubicFirst3DS or ACubicFlat3DS;N.Data.MatAcubic.MapSize:=256;N.Data.MatAcubic.FrameInterval:=7;AddChild(Root,N);
 AddChild(Root,Node(MAT_SHIN3PCT));AddChild(Root,Node(MAT_DECAL));AddChild(Root,Node($8001));
 M:=ReadMatEntryChunk(F,Root);MapPointers(M,Maps);Check(M.Name='fixture-material');Equal(M.Shininess,0.2);Equal(M.ShinStrength,0.21);Equal(M.Blur,0.22);Equal(M.Transparency,-0.23);Equal(M.TransFalloff,0.24);Equal(M.SelfIllumPct,0.25);
 Equal(M.Ambient.R,0.2);Equal(M.Diffuse.G,0.4);Equal(M.Specular.B,0.6);Equal(M.Bump.Map.Percent,0.73);
 Check(M.UseWireAbs);Check(M.UseFall);Check(M.UseBlur);Check(M.SelfIllum);Check(M.TwoSided);Check(M.Additive);Check(M.FaceMap);Check(M.Soften);Equal(M.WireSize,2.5);Check(M.Shading=stPhong);
 Check(M.Reflect.UseAuto);Check(M.Reflect.AutoMap.FirstFrame);Check(M.Reflect.AutoMap.Flat);Check(M.Reflect.AutoMap.Size=256);Check(M.Reflect.AutoMap.nthFrame=7);
 for I:=0 to 15 do Check(Maps[I].Name='fixture-material');
 for I:=0 to 14 do begin Check(Maps[DataIndex[I]].Data=Buffers[I]);Check(Maps[DataIndex[I]].DataSize=4);Check(PInteger(Buffers[I])^=I+123);FreeMem(Buffers[I]);Maps[DataIndex[I]].Data:=nil;end;
 ReleaseChunk(Root);Finalize(M);FillChar(M,SizeOf(M),0);
 Root:=Node($1234);Raised:=False;try M:=ReadMatEntryChunk(F,Root);except on E:Exception do Raised:=True;end;Check(Raised);ReleaseChunk(Root);
 Root:=Node(MAT_ENTRY);AddChild(Root,Node($FFFF));Raised:=False;try M:=ReadMatEntryChunk(F,Root);except on E:Exception do Raised:=True;end;Check(Raised);ReleaseChunk(Root);
 Root:=Node(MAT_ENTRY);AddChild(Root,StringNode(MAT_NAME));FailTag:=MAT_NAME;Raised:=False;try M:=ReadMatEntryChunk(F,Root);except on E:EAbort do Raised:=True;end;Check(Raised);FailTag:=0;ReleaseChunk(Root);
end;
procedure RunPacketChecks(var Count:Integer);
var F:TFile3DS;
begin Counter:=@Count;FailTag:=0;ReadChunkHook:=ReadPrepared;F:=TFile3DS.Create;try Defaults;Percentages(F);BitmapCases(F);MaterialCases(F);finally F.Free;ReadChunkHook:=nil;end;end;
end.
